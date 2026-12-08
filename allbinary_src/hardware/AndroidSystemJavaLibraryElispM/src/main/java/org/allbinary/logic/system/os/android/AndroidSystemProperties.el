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
;;;; package org.allbinary.logic.system.os.android

(defclass AndroidSystemProperties (JObject)
  ((f_commonStrings :initform nil)))

(defvar AndroidSystemProperties.jcell_SINGLETON :jnone)
(defun AndroidSystemProperties.jstatic_SINGLETON ()
  (when (eq AndroidSystemProperties.jcell_SINGLETON :jnone) (setq AndroidSystemProperties.jcell_SINGLETON nil) (setq AndroidSystemProperties.jcell_SINGLETON (AndroidSystemProperties.jnew_1 (jm_getContext_0 (ResourceUtil.jm_getInstance_0)))))
  AndroidSystemProperties.jcell_SINGLETON)
(defun AndroidSystemProperties.jset_SINGLETON (value) (setq AndroidSystemProperties.jcell_SINGLETON value))
(gv-define-simple-setter AndroidSystemProperties.jstatic_SINGLETON AndroidSystemProperties.jset_SINGLETON)

    
(defun AndroidSystemProperties.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AndroidSystemProperties.jstatic_SINGLETON)))))

    
(defun AndroidSystemProperties.jnew_1 (l_context)
  (let ((this (make-instance 'AndroidSystemProperties)))
    (AndroidSystemProperties.jinit_1 this l_context)
    this))

(defun AndroidSystemProperties.jinit_1 (this l_context)
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getDeviceId_0) (cl-defgeneric jm_getDeviceId_0 (this)))
(cl-defmethod jm_getDeviceId_0 ((this AndroidSystemProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))))

    
(unless (fboundp 'jm_getDeviceSoftwareVersion_0) (cl-defgeneric jm_getDeviceSoftwareVersion_0 (this)))
(cl-defmethod jm_getDeviceSoftwareVersion_0 ((this AndroidSystemProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (JR.lexicalField this 'f_commonStrings) 'f_DISABLE)))))

    
(unless (fboundp 'jm_getLine1Number_0) (cl-defgeneric jm_getLine1Number_0 (this)))
(cl-defmethod jm_getLine1Number_0 ((this AndroidSystemProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (JR.lexicalField this 'f_commonStrings) 'f_DISABLE)))))

    
(unless (fboundp 'jm_getNetworkCountryIso_0) (cl-defgeneric jm_getNetworkCountryIso_0 (this)))
(cl-defmethod jm_getNetworkCountryIso_0 ((this AndroidSystemProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (JR.lexicalField this 'f_commonStrings) 'f_DISABLE)))))

    
(unless (fboundp 'jm_getNetworkOperator_0) (cl-defgeneric jm_getNetworkOperator_0 (this)))
(cl-defmethod jm_getNetworkOperator_0 ((this AndroidSystemProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (JR.lexicalField this 'f_commonStrings) 'f_DISABLE)))))

    
(unless (fboundp 'jm_getNetworkOperatorName_0) (cl-defgeneric jm_getNetworkOperatorName_0 (this)))
(cl-defmethod jm_getNetworkOperatorName_0 ((this AndroidSystemProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (JR.lexicalField this 'f_commonStrings) 'f_DISABLE)))))

    
(unless (fboundp 'jm_getSimCountryIso_0) (cl-defgeneric jm_getSimCountryIso_0 (this)))
(cl-defmethod jm_getSimCountryIso_0 ((this AndroidSystemProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (JR.lexicalField this 'f_commonStrings) 'f_DISABLE)))))

    
(unless (fboundp 'jm_getSimOperator_0) (cl-defgeneric jm_getSimOperator_0 (this)))
(cl-defmethod jm_getSimOperator_0 ((this AndroidSystemProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (JR.lexicalField this 'f_commonStrings) 'f_DISABLE)))))

    
(unless (fboundp 'jm_getSimOperatorName_0) (cl-defgeneric jm_getSimOperatorName_0 (this)))
(cl-defmethod jm_getSimOperatorName_0 ((this AndroidSystemProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (JR.lexicalField this 'f_commonStrings) 'f_DISABLE)))))

    
(unless (fboundp 'jm_getSimSerialNumber_0) (cl-defgeneric jm_getSimSerialNumber_0 (this)))
(cl-defmethod jm_getSimSerialNumber_0 ((this AndroidSystemProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (JR.lexicalField this 'f_commonStrings) 'f_DISABLE)))))

    
(unless (fboundp 'jm_getSubscriberId_0) (cl-defgeneric jm_getSubscriberId_0 (this)))
(cl-defmethod jm_getSubscriberId_0 ((this AndroidSystemProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (JR.lexicalField this 'f_commonStrings) 'f_DISABLE)))))

    
(unless (fboundp 'jm_getVoiceMailAlphaTag_0) (cl-defgeneric jm_getVoiceMailAlphaTag_0 (this)))
(cl-defmethod jm_getVoiceMailAlphaTag_0 ((this AndroidSystemProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (JR.lexicalField this 'f_commonStrings) 'f_DISABLE)))))

    
(unless (fboundp 'jm_getVoiceMailNumber_0) (cl-defgeneric jm_getVoiceMailNumber_0 (this)))
(cl-defmethod jm_getVoiceMailNumber_0 ((this AndroidSystemProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (JR.lexicalField this 'f_commonStrings) 'f_DISABLE)))))

    
(unless (fboundp 'jm_getNetworkType_0) (cl-defgeneric jm_getNetworkType_0 (this)))
(cl-defmethod jm_getNetworkType_0 ((this AndroidSystemProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (- 1))))))

    
(unless (fboundp 'jm_getPhoneType_0) (cl-defgeneric jm_getPhoneType_0 (this)))
(cl-defmethod jm_getPhoneType_0 ((this AndroidSystemProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (- 1))))))

    
(unless (fboundp 'jm_getBoard_0) (cl-defgeneric jm_getBoard_0 (this)))
(cl-defmethod jm_getBoard_0 ((this AndroidSystemProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (Build.jstatic_BOARD)))))

    
(unless (fboundp 'jm_getBrand_0) (cl-defgeneric jm_getBrand_0 (this)))
(cl-defmethod jm_getBrand_0 ((this AndroidSystemProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (Build.jstatic_BRAND)))))

    
(unless (fboundp 'jm_getDevice_0) (cl-defgeneric jm_getDevice_0 (this)))
(cl-defmethod jm_getDevice_0 ((this AndroidSystemProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (Build.jstatic_DEVICE)))))

    
(unless (fboundp 'jm_getFingerprint_0) (cl-defgeneric jm_getFingerprint_0 (this)))
(cl-defmethod jm_getFingerprint_0 ((this AndroidSystemProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (Build.jstatic_FINGERPRINT)))))

    
(unless (fboundp 'jm_getHost_0) (cl-defgeneric jm_getHost_0 (this)))
(cl-defmethod jm_getHost_0 ((this AndroidSystemProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (Build.jstatic_HOST)))))

    
(unless (fboundp 'jm_getId_0) (cl-defgeneric jm_getId_0 (this)))
(cl-defmethod jm_getId_0 ((this AndroidSystemProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (Build.jstatic_ID)))))

    
(unless (fboundp 'jm_getModel_0) (cl-defgeneric jm_getModel_0 (this)))
(cl-defmethod jm_getModel_0 ((this AndroidSystemProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (Build.jstatic_MODEL)))))

    
(unless (fboundp 'jm_getProduct_0) (cl-defgeneric jm_getProduct_0 (this)))
(cl-defmethod jm_getProduct_0 ((this AndroidSystemProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (Build.jstatic_PRODUCT)))))

    
(unless (fboundp 'jm_getTags_0) (cl-defgeneric jm_getTags_0 (this)))
(cl-defmethod jm_getTags_0 ((this AndroidSystemProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (Build.jstatic_TAGS)))))

    
(unless (fboundp 'jm_getTime_0) (cl-defgeneric jm_getTime_0 (this)))
(cl-defmethod jm_getTime_0 ((this AndroidSystemProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (Build.jstatic_TIME)))))

    
(unless (fboundp 'jm_getType_0) (cl-defgeneric jm_getType_0 (this)))
(cl-defmethod jm_getType_0 ((this AndroidSystemProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (Build.jstatic_TYPE)))))

    
(unless (fboundp 'jm_getUser_0) (cl-defgeneric jm_getUser_0 (this)))
(cl-defmethod jm_getUser_0 ((this AndroidSystemProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (Build.jstatic_USER)))))


(JR.classPackage "AndroidSystemProperties" "org.allbinary.logic.system.os.android")

