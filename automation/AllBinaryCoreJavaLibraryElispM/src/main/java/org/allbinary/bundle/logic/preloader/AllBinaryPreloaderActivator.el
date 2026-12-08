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
;;;; package org.allbinary.bundle.logic.preloader

(defclass AllBinaryPreloaderActivator (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)))

(JR.registerInterfaces (quote AllBinaryPreloaderActivator) (quote (BundleActivator )))

(defvar AllBinaryPreloaderActivator.jcell_context :jnone)
(defun AllBinaryPreloaderActivator.jstatic_context ()
  (when (eq AllBinaryPreloaderActivator.jcell_context :jnone) (setq AllBinaryPreloaderActivator.jcell_context nil) (setq AllBinaryPreloaderActivator.jcell_context nil))
  AllBinaryPreloaderActivator.jcell_context)
(defun AllBinaryPreloaderActivator.jset_context (value) (setq AllBinaryPreloaderActivator.jcell_context value))
(gv-define-simple-setter AllBinaryPreloaderActivator.jstatic_context AllBinaryPreloaderActivator.jset_context)

(defvar AllBinaryPreloaderActivator.jcell_CRYPT_REGISTRY_NAME :jnone)
(defun AllBinaryPreloaderActivator.jstatic_CRYPT_REGISTRY_NAME ()
  (when (eq AllBinaryPreloaderActivator.jcell_CRYPT_REGISTRY_NAME :jnone) (setq AllBinaryPreloaderActivator.jcell_CRYPT_REGISTRY_NAME nil) (setq AllBinaryPreloaderActivator.jcell_CRYPT_REGISTRY_NAME "bundle.abcs.logic.system.loader.CryptService"))
  AllBinaryPreloaderActivator.jcell_CRYPT_REGISTRY_NAME)
(defun AllBinaryPreloaderActivator.jset_CRYPT_REGISTRY_NAME (value) (setq AllBinaryPreloaderActivator.jcell_CRYPT_REGISTRY_NAME value))
(gv-define-simple-setter AllBinaryPreloaderActivator.jstatic_CRYPT_REGISTRY_NAME AllBinaryPreloaderActivator.jset_CRYPT_REGISTRY_NAME)

    
(defun AllBinaryPreloaderActivator.jnew_0 ()
  (let ((this (make-instance 'AllBinaryPreloaderActivator)))
    (AllBinaryPreloaderActivator.jinit_0 this)
    this))

(defun AllBinaryPreloaderActivator.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun AllBinaryPreloaderActivator.jm_getBundleContext_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AllBinaryPreloaderActivator.jstatic_context)))))

    
(unless (fboundp 'jm_start_1) (cl-defgeneric jm_start_1 (this p1)))
(cl-defmethod jm_start_1 ((this AllBinaryPreloaderActivator) l_context)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "start")
            (setf (AllBinaryPreloaderActivator.jstatic_context) l_context)
            (jm_registerAsService_0 this)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "start" l_e)
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_registerAsService_0) (cl-defgeneric jm_registerAsService_0 (this)))
(cl-defmethod jm_registerAsService_0 ((this AllBinaryPreloaderActivator))
  (let (l_properties l_serviceRegistration l_serviceReference)
    (cl-block jreturn
        (setf l_properties (jm_createHashtable_0 (StdUtil.jm_getInstance_0)))
        (setf l_serviceRegistration (jm_registerService_3 (AllBinaryPreloaderActivator.jstatic_context) (AllBinaryPreloaderActivator.jstatic_CRYPT_REGISTRY_NAME) (CryptServiceFactory.jnew_0) l_properties))
        (setf l_serviceReference (jm_getReference_0 l_serviceRegistration))
        (setf l_serviceReference (jm_getServiceReference_1 (AllBinaryPreloaderActivator.jstatic_context) (AllBinaryPreloaderActivator.jstatic_CRYPT_REGISTRY_NAME)))
        (if (null l_serviceReference)
            (progn
            (JR.throw (JR.newException "Exception" "No Such Service Reference")))))))

    
(unless (fboundp 'jm_stop_1) (cl-defgeneric jm_stop_1 (this p1)))
(cl-defmethod jm_stop_1 ((this AllBinaryPreloaderActivator) l_context)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "stop"))))
(JR.inheritStatics "AllBinaryPreloaderActivator" "BundleActivator")


(JR.classPackage "AllBinaryPreloaderActivator" "org.allbinary.bundle.logic.preloader")

