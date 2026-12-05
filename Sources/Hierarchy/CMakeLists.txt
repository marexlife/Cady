cmake_minimum_required(VERSION 3.30)
project(Hierarchy)

add_library(${PROJECT_NAME}
    Guid.swift
    Managed.swift
    Updatable.swift
    Upstream.swift
    System.swift
    SubObject.swift
)
