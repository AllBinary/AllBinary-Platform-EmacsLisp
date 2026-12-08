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

(defclass MobileClientInformation (AbeClientInformation)
  ())

(defvar MobileClientInformation.jcell_DESC :jnone)
(defun MobileClientInformation.jstatic_DESC ()
  (when (eq MobileClientInformation.jcell_DESC :jnone) (setq MobileClientInformation.jcell_DESC nil) (setq MobileClientInformation.jcell_DESC "Mobile"))
  MobileClientInformation.jcell_DESC)
(defun MobileClientInformation.jset_DESC (value) (setq MobileClientInformation.jcell_DESC value))
(gv-define-simple-setter MobileClientInformation.jstatic_DESC MobileClientInformation.jset_DESC)

(defvar MobileClientInformation.jcell_ANDROID_DESC :jnone)
(defun MobileClientInformation.jstatic_ANDROID_DESC ()
  (when (eq MobileClientInformation.jcell_ANDROID_DESC :jnone) (setq MobileClientInformation.jcell_ANDROID_DESC nil) (setq MobileClientInformation.jcell_ANDROID_DESC (JR.concat "Android" (MobileClientInformation.jstatic_DESC))))
  MobileClientInformation.jcell_ANDROID_DESC)
(defun MobileClientInformation.jset_ANDROID_DESC (value) (setq MobileClientInformation.jcell_ANDROID_DESC value))
(gv-define-simple-setter MobileClientInformation.jstatic_ANDROID_DESC MobileClientInformation.jset_ANDROID_DESC)

    
(defun MobileClientInformation.jnew_4 (l_name l_version l_specialName l_shortName)
  (let ((this (make-instance 'MobileClientInformation)))
    (MobileClientInformation.jinit_4 this l_name l_version l_specialName l_shortName)
    this))

(defun MobileClientInformation.jinit_4 (this l_name l_version l_specialName l_shortName)
  (let (l_string l_number l_commonStrings)
    (cl-block jreturn
        (progn (JR.superInit "AbeClientInformation" 4 this l_name l_version (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) l_specialName) (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE)) (jm_get_0 (PartnerIdentifierFileUtil.jm_getInstance_0)))) l_shortName) nil)
        (setf l_string (jm_getSpecialName_0 this))
        (setf l_number (JR.substring l_string (JR.i32 (- (length l_string) 1))))
        (if (null (Integer.jm_getInteger_1 l_number))
            (progn
            (jm_setHardSale_1 this nil)))
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (if (jm_isHardSale_0 this)
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Use Hard Coded Selling" this (slot-value l_commonStrings 'f_CONSTRUCTOR)))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Don't Use Hard Coded Selling" this (slot-value l_commonStrings 'f_CONSTRUCTOR))))))
  this)

    
(unless (fboundp 'jm_toHashtable_0) (cl-defgeneric jm_toHashtable_0 (this)))
(cl-defmethod jm_toHashtable_0 ((this MobileClientInformation))
  (let (l_hashtable l_registrationConfiguration)
    (cl-block jreturn
        (setf l_hashtable (JR.superCall (quote AbeClientInformation) (function jm_toHashtable_0) this))
        (setf l_registrationConfiguration (RegistrationConfiguration.jm_getInstance_0))
        (jm_put_2 l_hashtable (slot-value l_registrationConfiguration 'f_NAME) (jm_getRegistrationCode_0 l_registrationConfiguration))
        (cl-return-from jreturn l_hashtable))))
(JR.inheritStatics "MobileClientInformation" "AbeClientInformation")


(JR.classPackage "MobileClientInformation" "org.allbinary.logic.system.security.licensing")

