#!/bin/bash

# Create token
token=$(kubeadm token generate)

# Upload certs and capture certificate key
certkey=$(kubeadm init phase upload-certs --upload-certs | tail -1)

# Generate join command
kubeadm token create $token \
  --print-join-command \
  --certificate-key $certkey
