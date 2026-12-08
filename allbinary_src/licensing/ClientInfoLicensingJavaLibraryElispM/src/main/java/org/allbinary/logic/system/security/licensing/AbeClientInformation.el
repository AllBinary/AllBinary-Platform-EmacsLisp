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

; This is the information sent to the license server
(defclass AbeClientInformation (ClientInformation)
  ((f_logUtil :initform nil)))

    
(defun AbeClientInformation.jnew_4 (l_name l_version l_specialName l_shortName)
  (let ((this (make-instance 'AbeClientInformation)))
    (AbeClientInformation.jinit_4 this l_name l_version l_specialName l_shortName)
    this))

(defun AbeClientInformation.jinit_4 (this l_name l_version l_specialName l_shortName)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "ClientInformation" 4 this l_name l_version l_specialName l_shortName)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0)) nil)))
  this)

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this AbeClientInformation))
  (let (l_licenseInitInfo l_stringValidationUtil l_NONE l_commonStrings l_logUtil)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_setOperatingSystemInterface_1 this (jm_getOperatingSystemInstance_0 (OperatingSystemFactory.jm_getInstance_0)))
            (setf l_licenseInitInfo (jm_read_0 (LicenseInitInfoUtil.jm_getInstance_0)))
            (jm_setLicenseId_1 this (jm_getLicenseId_0 l_licenseInitInfo))
            (jm_setLicenseServers_1 this (jm_getServerList_0 l_licenseInitInfo))
            (setf l_stringValidationUtil (StringValidationUtil.jm_getInstance_0))
            (if (jm_isEmpty_1 l_stringValidationUtil (jm_getLicenseId_0 this))
                (progn
                (setf l_NONE "No License Id")
                (jm_setLicenseId_1 this l_NONE)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (PreLogUtil.jm_put_3 (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "Special Name: ") (jm_getSpecialName_0 this))) this (slot-value l_commonStrings 'f_CONSTRUCTOR))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_logUtil (LogUtil.jm_getInstance_0))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 l_logUtil (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_CONSTRUCTOR) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "AbeClientInformation" "ClientInformation")


(JR.classPackage "AbeClientInformation" "org.allbinary.logic.system.security.licensing")

