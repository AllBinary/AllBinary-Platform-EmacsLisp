;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.input

(defclass ActivityFractureControllerUtilFactory (JObject)
  ())

(defun ActivityFractureControllerUtilFactory.jnew_0 ()
  (let ((this (make-instance 'ActivityFractureControllerUtilFactory)))
    (ActivityFractureControllerUtilFactory.jinit_0 this)
    this))

(defun ActivityFractureControllerUtilFactory.jinit_0 (this)
  this)

    
(defun ActivityFractureControllerUtilFactory.jm_getInstance_0 ()
  (let (l_SDK_VERSION)
    (cl-block jreturn
        (setf l_SDK_VERSION (jm_getVersion_0 (AndroidInfoFactory.jm_getInstance_0)))
        (if (<= l_SDK_VERSION 8)
            (progn
            (cl-return-from jreturn (AndroidAPI1KeyFactory.jm_getInstance_0)))
            (if (<= l_SDK_VERSION 11)
            (progn
            (cl-return-from jreturn (AndroidAPI9KeyFactory.jm_getInstance_0)))
            (progn
            (cl-return-from jreturn (AndroidAPI12KeyFactory.jm_getAPI12Instance_0))))))))


(JR.classPackage "ActivityFractureControllerUtilFactory" "org.allbinary.game.input")

