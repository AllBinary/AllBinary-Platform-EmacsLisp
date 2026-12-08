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
;;;; package org.allbinary.logic.system.security.licensing.registration

(defclass RegistrationConfiguration (JObject)
  ((f_registrationCode :initform nil)
   (f_NAME :initform nil)))

(defvar RegistrationConfiguration.jcell_SINGLETON :jnone)
(defun RegistrationConfiguration.jstatic_SINGLETON ()
  (when (eq RegistrationConfiguration.jcell_SINGLETON :jnone) (setq RegistrationConfiguration.jcell_SINGLETON nil) (setq RegistrationConfiguration.jcell_SINGLETON (RegistrationConfiguration.jnew_0)))
  RegistrationConfiguration.jcell_SINGLETON)
(defun RegistrationConfiguration.jset_SINGLETON (value) (setq RegistrationConfiguration.jcell_SINGLETON value))
(gv-define-simple-setter RegistrationConfiguration.jstatic_SINGLETON RegistrationConfiguration.jset_SINGLETON)

    
(defun RegistrationConfiguration.jnew_0 ()
  (let ((this (make-instance 'RegistrationConfiguration)))
    (RegistrationConfiguration.jinit_0 this)
    this))

(defun RegistrationConfiguration.jinit_0 (this)
    (setf (slot-value this 'f_registrationCode) "No Registration Code")
    (setf (slot-value this 'f_NAME) "registrationid")
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun RegistrationConfiguration.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (RegistrationConfiguration.jstatic_SINGLETON)))))

    
(unless (fboundp 'jm_read_0) (cl-defgeneric jm_read_0 (this)))
(cl-defmethod jm_read_0 ((this RegistrationConfiguration))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_write_0) (cl-defgeneric jm_write_0 (this)))
(cl-defmethod jm_write_0 ((this RegistrationConfiguration))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this RegistrationConfiguration))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "Registration Code: ") (jm_getRegistrationCode_0 this)))))))

    
(unless (fboundp 'jm_setRegistrationCode_1) (cl-defgeneric jm_setRegistrationCode_1 (this p1)))
(cl-defmethod jm_setRegistrationCode_1 ((this RegistrationConfiguration) l_registrationCode)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_registrationCode) l_registrationCode))))

    
(unless (fboundp 'jm_getRegistrationCode_0) (cl-defgeneric jm_getRegistrationCode_0 (this)))
(cl-defmethod jm_getRegistrationCode_0 ((this RegistrationConfiguration))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_registrationCode)))))


(JR.classPackage "RegistrationConfiguration" "org.allbinary.logic.system.security.licensing.registration")

