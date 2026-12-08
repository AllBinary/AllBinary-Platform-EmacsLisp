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

(defclass OperatingSystemFactory (JObject)
  ((f_logUtil :initform nil)
   (f_genericOperatingSystem :initform nil)))

(defvar OperatingSystemFactory.jcell_instance :jnone)
(defun OperatingSystemFactory.jstatic_instance ()
  (when (eq OperatingSystemFactory.jcell_instance :jnone) (setq OperatingSystemFactory.jcell_instance nil) (setq OperatingSystemFactory.jcell_instance (OperatingSystemFactory.jnew_0)))
  OperatingSystemFactory.jcell_instance)
(defun OperatingSystemFactory.jset_instance (value) (setq OperatingSystemFactory.jcell_instance value))
(gv-define-simple-setter OperatingSystemFactory.jstatic_instance OperatingSystemFactory.jset_instance)

    
(defun OperatingSystemFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (OperatingSystemFactory.jstatic_instance)))))

    
(defun OperatingSystemFactory.jnew_0 ()
  (let ((this (make-instance 'OperatingSystemFactory)))
    (OperatingSystemFactory.jinit_0 this)
    this))

(defun OperatingSystemFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_genericOperatingSystem) (NoOperatingSystem.jstatic_NO_OPERATING_SYSTEM))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getOperatingSystemInstance_0) (cl-defgeneric jm_getOperatingSystemInstance_0 (this)))
(cl-defmethod jm_getOperatingSystemInstance_0 ((this OperatingSystemFactory))
  (let (l_commonStrings l_osString)
    (cl-block jreturn
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (condition-case jcaught (progn
            (setf l_osString (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "OperatingSystem Info: ") (jm_toString_0 (JR.lexicalField this 'f_genericOperatingSystem)))))
            (JR.println l_osString)
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_osString this (slot-value l_commonStrings 'f_GET_INSTANCE))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_GET_INSTANCE) l_e))) (t (signal (car jcaught) (cdr jcaught))))))
        (cl-return-from jreturn (JR.lexicalField this 'f_genericOperatingSystem)))))


(JR.classPackage "OperatingSystemFactory" "org.allbinary.logic.system.os")

