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
;;;; package org.allbinary.logic.system.security

(defclass AbKeys (JObject)
  ((f_logUtil :initform nil)))

(defvar AbKeys.jcell_instance :jnone)
(defun AbKeys.jstatic_instance ()
  (when (eq AbKeys.jcell_instance :jnone) (setq AbKeys.jcell_instance nil) (setq AbKeys.jcell_instance (AbKeys.jnew_0)))
  AbKeys.jcell_instance)
(defun AbKeys.jset_instance (value) (setq AbKeys.jcell_instance value))
(gv-define-simple-setter AbKeys.jstatic_instance AbKeys.jset_instance)

    
(defun AbKeys.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AbKeys.jstatic_instance)))))

    
(defun AbKeys.jnew_0 ()
  (let ((this (make-instance 'AbKeys)))
    (AbKeys.jinit_0 this)
    this))

(defun AbKeys.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getKey_2) (cl-defgeneric jm_getKey_2 (this p1 p2)))
(cl-defmethod jm_getKey_2 ((this AbKeys) l_abeClientInformation l_keyName)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Getting Key: " l_keyName) this "getKey")
            (if (or (or (or (= (JR.compareTo l_keyName "DirectX 8") 0) (= (JR.compareTo l_keyName "DirectX") 0)) (= (JR.compareTo l_keyName "Low Level") 0)) (= (JR.compareTo l_keyName "System Drivers") 0))
                (progn
                (cl-return-from jreturn "Temp For Input Library")))
            (cl-return-from jreturn (jm_getKey_1 (jm_getLicenseInstance_1 (AbeLicenseInterfaceFactory.jm_getInstance_0) l_abeClientInformation) l_keyName))) (error (cond
 ((JR.catchMatches jcaught (quote (LicensingException ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e)))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) "Licensing Failure" this "getKey()" l_e)
            (JR.throw (LicensingException.jnew_1 "Unknown License Failure")))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "AbKeys" "org.allbinary.logic.system.security")

