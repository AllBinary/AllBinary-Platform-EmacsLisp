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
;;;; package org.allbinary.logic.system.security.licensing

(defclass LicenseTypeFactory (JObject)
  ((f_UNKNOWN :initform nil)
   (f_DEMO :initform nil)
   (f_NORMAL :initform nil)))

(defvar LicenseTypeFactory.jcell_instance :jnone)
(defun LicenseTypeFactory.jstatic_instance ()
  (when (eq LicenseTypeFactory.jcell_instance :jnone) (setq LicenseTypeFactory.jcell_instance nil) (setq LicenseTypeFactory.jcell_instance (LicenseTypeFactory.jnew_0)))
  LicenseTypeFactory.jcell_instance)
(defun LicenseTypeFactory.jset_instance (value) (setq LicenseTypeFactory.jcell_instance value))
(gv-define-simple-setter LicenseTypeFactory.jstatic_instance LicenseTypeFactory.jset_instance)

(defun LicenseTypeFactory.jnew_0 ()
  (let ((this (make-instance 'LicenseTypeFactory)))
    (LicenseTypeFactory.jinit_0 this)
    this))

(defun LicenseTypeFactory.jinit_0 (this)
    (setf (slot-value this 'f_UNKNOWN) (LicenseType.jnew_1 (slot-value (CommonStrings.jm_getInstance_0) 'f_UNKNOWN)))
    (setf (slot-value this 'f_DEMO) (LicenseType.jnew_1 "Demo"))
    (setf (slot-value this 'f_NORMAL) (LicenseType.jnew_1 "Normal"))
  this)

    
(defun LicenseTypeFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (LicenseTypeFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this LicenseTypeFactory) l_name)
  (let ()
    (cl-block jreturn
        (if (= (jm_compareTo_1 (jm_getName_0 (JR.lexicalField this 'f_DEMO)) l_name) 0)
            (progn
            (cl-return-from jreturn (JR.lexicalField this 'f_DEMO)))
            (if (= (jm_compareTo_1 (jm_getName_0 (JR.lexicalField this 'f_NORMAL)) l_name) 0)
            (progn
            (cl-return-from jreturn (JR.lexicalField this 'f_NORMAL)))))
        (cl-return-from jreturn (JR.lexicalField this 'f_UNKNOWN)))))


(JR.classPackage "LicenseTypeFactory" "org.allbinary.logic.system.security.licensing")

