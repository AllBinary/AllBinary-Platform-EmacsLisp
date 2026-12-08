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

(defclass AndroidOS (GenericOperatingSystem)
  ((f_stringBuffer :initform nil)
   (f_DEVICE_ID :initform nil)
   (f_DEVICE_SOFTWARE_VERSION :initform nil)
   (f_LINE_1_NUMBER :initform nil)
   (f_OUYA :initform nil)))

    
(defun AndroidOS.jnew_0 ()
  (let ((this (make-instance 'AndroidOS)))
    (AndroidOS.jinit_0 this)
    this))

(defun AndroidOS.jinit_0 (this)
  (JR.superInit "GenericOperatingSystem" 0 this)
    (setf (slot-value this 'f_stringBuffer) (StringMaker.jnew_0))
    (setf (slot-value this 'f_DEVICE_ID) "DeviceId")
    (setf (slot-value this 'f_DEVICE_SOFTWARE_VERSION) "DeviceSoftwareVersion")
    (setf (slot-value this 'f_LINE_1_NUMBER) "Line1Number")
    (setf (slot-value this 'f_OUYA) "ouya")
  (let (l_SDK_VERSION l_properties l_commonStrings)
    (cl-block jreturn
        (setf l_SDK_VERSION (jm_getVersion_0 (AndroidInfoFactory.jm_getInstance_0)))
        (if (> l_SDK_VERSION 10)
            (progn
            (setf (JR.lexicalField this 'f_scalable) t)))
        (setf l_properties (AndroidSystemProperties.jm_getInstance_0))
        (setf l_commonStrings (CommonSeps.jm_getInstance_0))
        (jm_append_1 (JR.lexicalField this 'f_stringBuffer) (JR.lexicalField this 'f_DEVICE_ID))
        (jm_append_1 (JR.lexicalField this 'f_stringBuffer) (slot-value l_commonStrings 'f_EQUALS))
        (jm_append_1 (JR.lexicalField this 'f_stringBuffer) (jm_getDeviceId_0 l_properties))
        (jm_append_1 (JR.lexicalField this 'f_stringBuffer) (slot-value l_commonStrings 'f_SPACE))
        (jm_append_1 (JR.lexicalField this 'f_stringBuffer) (JR.lexicalField this 'f_DEVICE_SOFTWARE_VERSION))
        (jm_append_1 (JR.lexicalField this 'f_stringBuffer) (slot-value l_commonStrings 'f_EQUALS))
        (jm_append_1 (JR.lexicalField this 'f_stringBuffer) (jm_getDeviceSoftwareVersion_0 l_properties))
        (jm_append_1 (JR.lexicalField this 'f_stringBuffer) (slot-value l_commonStrings 'f_SPACE))
        (jm_append_1 (JR.lexicalField this 'f_stringBuffer) (JR.lexicalField this 'f_LINE_1_NUMBER))
        (jm_append_1 (JR.lexicalField this 'f_stringBuffer) (slot-value l_commonStrings 'f_EQUALS))
        (jm_append_1 (JR.lexicalField this 'f_stringBuffer) (jm_getLine1Number_0 l_properties))
        (jm_append_1 (JR.lexicalField this 'f_stringBuffer) (slot-value l_commonStrings 'f_SPACE))
        (jm_append_1 (JR.lexicalField this 'f_stringBuffer) "NetworkCountryIso")
        (jm_append_1 (JR.lexicalField this 'f_stringBuffer) (slot-value l_commonStrings 'f_EQUALS))
        (jm_append_1 (JR.lexicalField this 'f_stringBuffer) (jm_getNetworkCountryIso_0 l_properties))
        (jm_append_1 (JR.lexicalField this 'f_stringBuffer) (slot-value l_commonStrings 'f_SPACE))
        (jm_append_1 (JR.lexicalField this 'f_stringBuffer) "NetworkOperator")
        (jm_append_1 (JR.lexicalField this 'f_stringBuffer) (slot-value l_commonStrings 'f_EQUALS))
        (jm_append_1 (JR.lexicalField this 'f_stringBuffer) (jm_getNetworkOperator_0 l_properties))
        (jm_append_1 (JR.lexicalField this 'f_stringBuffer) (slot-value l_commonStrings 'f_SPACE))
        (jm_append_1 (JR.lexicalField this 'f_stringBuffer) "NetworkOperatorName")
        (jm_append_1 (JR.lexicalField this 'f_stringBuffer) (slot-value l_commonStrings 'f_EQUALS))
        (jm_append_1 (JR.lexicalField this 'f_stringBuffer) (jm_getNetworkOperatorName_0 l_properties))
        (jm_append_1 (JR.lexicalField this 'f_stringBuffer) (slot-value l_commonStrings 'f_SPACE))
        (jm_append_1 (JR.lexicalField this 'f_stringBuffer) "NetworkType")
        (jm_append_1 (JR.lexicalField this 'f_stringBuffer) (slot-value l_commonStrings 'f_EQUALS))
        (jm_appendint_1 (JR.lexicalField this 'f_stringBuffer) (jm_getNetworkType_0 l_properties))
        (jm_append_1 (JR.lexicalField this 'f_stringBuffer) (slot-value l_commonStrings 'f_SPACE))
        (jm_append_1 (JR.lexicalField this 'f_stringBuffer) "PhoneType")
        (jm_append_1 (JR.lexicalField this 'f_stringBuffer) (slot-value l_commonStrings 'f_EQUALS))
        (jm_appendint_1 (JR.lexicalField this 'f_stringBuffer) (jm_getPhoneType_0 l_properties))
        (jm_append_1 (JR.lexicalField this 'f_stringBuffer) (slot-value l_commonStrings 'f_SPACE))
        (jm_append_1 (JR.lexicalField this 'f_stringBuffer) "SimCountryIso")
        (jm_append_1 (JR.lexicalField this 'f_stringBuffer) (slot-value l_commonStrings 'f_EQUALS))
        (jm_append_1 (JR.lexicalField this 'f_stringBuffer) (jm_getSimCountryIso_0 l_properties))
        (jm_append_1 (JR.lexicalField this 'f_stringBuffer) (slot-value l_commonStrings 'f_SPACE))
        (jm_append_1 (JR.lexicalField this 'f_stringBuffer) "SimOperator")
        (jm_append_1 (JR.lexicalField this 'f_stringBuffer) (slot-value l_commonStrings 'f_EQUALS))
        (jm_append_1 (JR.lexicalField this 'f_stringBuffer) (jm_getSimOperator_0 l_properties))
        (jm_append_1 (JR.lexicalField this 'f_stringBuffer) (slot-value l_commonStrings 'f_SPACE))
        (jm_append_1 (JR.lexicalField this 'f_stringBuffer) "SimOperatorName")
        (jm_append_1 (JR.lexicalField this 'f_stringBuffer) (slot-value l_commonStrings 'f_EQUALS))
        (jm_append_1 (JR.lexicalField this 'f_stringBuffer) (jm_getSimOperatorName_0 l_properties))
        (jm_append_1 (JR.lexicalField this 'f_stringBuffer) (slot-value l_commonStrings 'f_SPACE))
        (jm_append_1 (JR.lexicalField this 'f_stringBuffer) "SimSerialNumber")
        (jm_append_1 (JR.lexicalField this 'f_stringBuffer) (slot-value l_commonStrings 'f_EQUALS))
        (jm_append_1 (JR.lexicalField this 'f_stringBuffer) (jm_getSimSerialNumber_0 l_properties))
        (jm_append_1 (JR.lexicalField this 'f_stringBuffer) (slot-value l_commonStrings 'f_SPACE))
        (jm_append_1 (JR.lexicalField this 'f_stringBuffer) "SubscriberId")
        (jm_append_1 (JR.lexicalField this 'f_stringBuffer) (slot-value l_commonStrings 'f_EQUALS))
        (jm_append_1 (JR.lexicalField this 'f_stringBuffer) (jm_getSubscriberId_0 l_properties))
        (jm_append_1 (JR.lexicalField this 'f_stringBuffer) (slot-value l_commonStrings 'f_SPACE))
        (jm_append_1 (JR.lexicalField this 'f_stringBuffer) "VoiceMailAlphaTag")
        (jm_append_1 (JR.lexicalField this 'f_stringBuffer) (slot-value l_commonStrings 'f_EQUALS))
        (jm_append_1 (JR.lexicalField this 'f_stringBuffer) (jm_getVoiceMailAlphaTag_0 l_properties))
        (jm_append_1 (JR.lexicalField this 'f_stringBuffer) (slot-value l_commonStrings 'f_SPACE))
        (jm_append_1 (JR.lexicalField this 'f_stringBuffer) "VoiceMailNumber")
        (jm_append_1 (JR.lexicalField this 'f_stringBuffer) (slot-value l_commonStrings 'f_EQUALS))
        (jm_append_1 (JR.lexicalField this 'f_stringBuffer) (jm_getVoiceMailNumber_0 l_properties))
        (jm_append_1 (JR.lexicalField this 'f_stringBuffer) (slot-value l_commonStrings 'f_SPACE))))
  this)

    
(unless (fboundp 'jm_isOverScan_0) (cl-defgeneric jm_isOverScan_0 (this)))
(cl-defmethod jm_isOverScan_0 ((this AndroidOS))
  (let (l_properties)
    (cl-block jreturn
        (setf l_properties (AndroidSystemProperties.jm_getInstance_0))
        (if (>= (JR.indexOf (jm_toLowerCase_0 (jm_getDevice_0 l_properties)) (JR.lexicalField this 'f_OUYA)) 0)
            (progn
            (cl-return-from jreturn t)))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getOverScanXPercent_0) (cl-defgeneric jm_getOverScanXPercent_0 (this)))
(cl-defmethod jm_getOverScanXPercent_0 ((this AndroidOS))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 90))))

    
(unless (fboundp 'jm_getOverScanYPercent_0) (cl-defgeneric jm_getOverScanYPercent_0 (this)))
(cl-defmethod jm_getOverScanYPercent_0 ((this AndroidOS))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 90))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this AndroidOS))
  (let (l_osBuffer)
    (cl-block jreturn
        (setf l_osBuffer (StringMaker.jnew_0))
        (jm_append_1 l_osBuffer (JR.superCall (quote GenericOperatingSystem) (function jm_toString_0) this))
        (jm_append_1 l_osBuffer (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE))
        (jm_append_1 l_osBuffer (JR.unescape "Other System Info: \\n"))
        (jm_append_1 l_osBuffer (jm_toString_0 (JR.lexicalField this 'f_stringBuffer)))
        (cl-return-from jreturn (jm_toString_0 l_osBuffer)))))
(JR.inheritStatics "AndroidOS" "GenericOperatingSystem")


(JR.classPackage "AndroidOS" "org.allbinary.logic.system.os.android")

