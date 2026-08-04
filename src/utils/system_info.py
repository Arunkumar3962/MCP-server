import platform
import socket
import getpass


def get_system_information():
    return {
        "computer_name": socket.gethostname(),
        "operating_system": platform.system(),
        "os_version": platform.version(),
        "python_version": platform.python_version(),
        "current_user": getpass.getuser()
    }