FROM gitlab/gitlab-ce:latest

# Configure external URL
ENV GITLAB_OMNIBUS_CONFIG="external_url 'http://192.168.93.11:8090'; gitlab_rails['gitlab_shell_ssh_port'] = 22"

# Expose required ports
EXPOSE 80 443 22 8090

# Volumes for persistence
VOLUME ["/etc/gitlab", "/var/log/gitlab", "/var/opt/gitlab"]

# Start GitLab
CMD ["/assets/wrapper"]
