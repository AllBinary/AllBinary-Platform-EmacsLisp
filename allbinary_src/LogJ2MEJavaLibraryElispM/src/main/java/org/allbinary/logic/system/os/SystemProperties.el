;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
;;;; 
;;;; By agreeing to this license you and any business entity you represent are
;;;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;;; 
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;;; 
;;;; Created By: Travis Berthelot
;;;;   
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.logic.system.os

;ActualPlatform
(defclass SystemProperties (JObject)
  ((f_OS_NAME :initform nil)
   (f_OS_ARCH :initform nil)
   (f_OS_VERSION :initform nil)
   (f_USER_HOME :initform nil)))

(defvar SystemProperties.jcell_instance :jnone)
(defun SystemProperties.jstatic_instance ()
  (when (eq SystemProperties.jcell_instance :jnone) (setq SystemProperties.jcell_instance nil) (setq SystemProperties.jcell_instance (SystemProperties.jnew_0)))
  SystemProperties.jcell_instance)
(defun SystemProperties.jset_instance (value) (setq SystemProperties.jcell_instance value))
(gv-define-simple-setter SystemProperties.jstatic_instance SystemProperties.jset_instance)

    
(defun SystemProperties.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (SystemProperties.jstatic_instance)))))

    
(defun SystemProperties.jnew_0 ()
  (let ((this (make-instance 'SystemProperties)))
    (SystemProperties.jinit_0 this)
    this))

(defun SystemProperties.jinit_0 (this)
    (setf (slot-value this 'f_OS_NAME) "os.name")
    (setf (slot-value this 'f_OS_ARCH) "os.arch")
    (setf (slot-value this 'f_OS_VERSION) "os.version")
    (setf (slot-value this 'f_USER_HOME) "user.home")
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this SystemProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (System.jm_getProperty_1 (JR.lexicalField this 'f_OS_NAME))))))

    
(unless (fboundp 'jm_getArch_0) (cl-defgeneric jm_getArch_0 (this)))
(cl-defmethod jm_getArch_0 ((this SystemProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (System.jm_getProperty_1 (JR.lexicalField this 'f_OS_ARCH))))))

    
(unless (fboundp 'jm_getVersion_0) (cl-defgeneric jm_getVersion_0 (this)))
(cl-defmethod jm_getVersion_0 ((this SystemProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (System.jm_getProperty_1 (JR.lexicalField this 'f_OS_VERSION))))))

    
(unless (fboundp 'jm_getUserHomePath_0) (cl-defgeneric jm_getUserHomePath_0 (this)))
(cl-defmethod jm_getUserHomePath_0 ((this SystemProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (System.jm_getProperty_1 (JR.lexicalField this 'f_USER_HOME))))))


(JR.classPackage "SystemProperties" "org.allbinary.logic.system.os")

