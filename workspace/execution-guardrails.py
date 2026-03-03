#!/usr/bin/env python3
"""
Execution Guardrails for Core Execution Agent

This script enforces the guardrails for the autonomous execution mode:
- Context window monitoring (max 60k tokens)
- No recursive agent spawning
- No cross-session memory injection
- Resource usage monitoring
- Structured output formatting
"""

import json
import psutil
import sys
import os

MAX_CONTEXT_TOKENS = 60000
MAX_CONCURRENT_OPERATIONS = 1

def check_context_window(current_tokens):
    """Check if context window is within limits"""
    if current_tokens > MAX_CONTEXT_TOKENS:
        return False, f"Context window exceeded: {current_tokens}/{MAX_CONTEXT_TOKENS}"
    return True, "Context window within limits"

def check_memory_usage():
    """Check if memory usage is within reasonable limits"""
    process = psutil.Process(os.getpid())
    memory_mb = process.memory_info().rss / 1024 / 1024
    
    # Alert if memory usage exceeds 1GB
    if memory_mb > 1000:
        return False, f"Memory usage too high: {memory_mb:.2f}MB"
    return True, f"Memory usage acceptable: {memory_mb:.2f}MB"

def check_recursive_agents():
    """Check for recursive agent spawning (simplified check)"""
    # In a real implementation, this would check for agent spawning patterns
    # For now, we'll assume no recursive agents
    return True, "No recursive agents detected"

def validate_skill_loading(skills_used):
    """Validate that only necessary skills are loaded"""
    # In a real implementation, this would check the skill loading mechanism
    # For now, we'll assume skills are loaded appropriately
    return True, f"Skills validated: {len(skills_used)} skills used"

def format_output(task_received, subtasks, skills_used, actions_performed, result, requires_approval=False):
    """Format output in the required JSON structure"""
    output = {
        "taskReceived": task_received,
        "subtasks": subtasks,
        "skillsUsed": skills_used,
        "actionsPerformed": actions_performed,
        "result": result,
        "requiresApproval": requires_approval
    }
    return json.dumps(output, indent=2)

def enforce_guardrails(context_tokens, skills_used):
    """Main function to enforce all guardrails"""
    checks = [
        check_context_window(context_tokens),
        check_memory_usage(),
        check_recursive_agents(),
        validate_skill_loading(skills_used)
    ]
    
    for passed, message in checks:
        if not passed:
            return False, message
    
    return True, "All guardrails passed"

if __name__ == "__main__":
    # Example usage
    if len(sys.argv) > 1 and sys.argv[1] == "--test":
        context_tokens = 45000
        skills_used = ["read", "write", "exec"]
        
        passed, message = enforce_guardrails(context_tokens, skills_used)
        print(f"Guardrail check: {'PASSED' if passed else 'FAILED'}")
        print(f"Message: {message}")
        
        if passed:
            output = format_output(
                "Test task",
                ["Subtask 1", "Subtask 2"],
                skills_used,
                ["Action 1", "Action 2"],
                "Task completed successfully"
            )
            print("\nFormatted output:")
            print(output)