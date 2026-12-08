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
;;;; package org.allbinary.logic.system.security.licensing.client

(defclass AbeLicenseClient (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_MINSERVERS :initform 0)))

    
(defun AbeLicenseClient.jnew_0 ()
  (let ((this (make-instance 'AbeLicenseClient)))
    (AbeLicenseClient.jinit_0 this)
    this))

(defun AbeLicenseClient.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_MINSERVERS) 3)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_get_1) (cl-defgeneric jm_get_1 (this p1)))
(cl-defmethod jm_get_1 ((this AbeLicenseClient) l_abeClientInformation)
  (let (l_xmlRpcAbeLicenseClient l_abeLicenseInterface l_licenseId l_servers l_isNewLicenseId l_isBetterServerList l_stringValidationUtil l_initInfo)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_GET))
            (setf l_xmlRpcAbeLicenseClient (XmlRpcAbeLicenseRetrievalClient.jnew_1 l_abeClientInformation))
            (setf l_abeLicenseInterface (jm_get_1 l_xmlRpcAbeLicenseClient nil))
            (setf l_licenseId (jm_getLicenseId_0 l_abeLicenseInterface))
            (setf l_servers (jm_getServers_0 l_abeLicenseInterface))
            (setf l_isNewLicenseId nil)
            (setf l_isBetterServerList nil)
            (setf l_stringValidationUtil (StringValidationUtil.jm_getInstance_0))
            (if (and (jm_isEmpty_1 l_stringValidationUtil (jm_getLicenseId_0 l_abeClientInformation)) (not (jm_isSameId_1 l_abeClientInformation l_licenseId)))
                (progn
                (setf l_isNewLicenseId t)))
            (if (and (>= (jm_size_0 l_servers) (JR.lexicalField this 'f_MINSERVERS)) (jm_isLargerOrDifferentServerList_1 l_abeClientInformation l_servers))
                (progn
                (setf l_isBetterServerList t)))
            (if (or l_isBetterServerList l_isNewLicenseId)
                (progn
                (setf l_initInfo (jm_read_0 (LicenseInitInfoUtil.jm_getInstance_0)))
                (jm_setLicenseId_1 l_initInfo l_licenseId)
                (jm_setServerList_1 l_initInfo l_servers)
                (jm_write_1 (LicenseInitInfoUtil.jm_getInstance_0) l_initInfo)
                (jm_init_0 l_abeClientInformation)))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_GET))
            (cl-return-from jreturn l_abeLicenseInterface)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "AbeLicenseClient" "org.allbinary.logic.system.security.licensing.client")

