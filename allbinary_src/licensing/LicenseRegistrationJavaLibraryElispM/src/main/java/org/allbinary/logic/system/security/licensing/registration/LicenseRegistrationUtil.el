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

(defclass LicenseRegistrationUtil (JObject)
  ())

    
(defun LicenseRegistrationUtil.jnew_0 ()
  (let ((this (make-instance 'LicenseRegistrationUtil)))
    (LicenseRegistrationUtil.jinit_0 this)
    this))

(defun LicenseRegistrationUtil.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun LicenseRegistrationUtil.jm_process_2 (l_abeClientInformation l_registrationId)
  (let (l_commonStrings l_registrationConfiguration l_hashtable)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (PreLogUtil.jm_put_3 (JR.concat (slot-value (CommonLabels.jm_getInstance_0) 'f_START_LABEL) "License Registration") "LicenseRegistrationUtil" (slot-value l_commonStrings 'f_PROCESS))
            (setf l_registrationConfiguration (RegistrationConfiguration.jm_getInstance_0))
            (jm_setRegistrationCode_1 l_registrationConfiguration l_registrationId)
            (jm_write_0 l_registrationConfiguration)
            (setf l_hashtable (jm_toHashtable_0 l_abeClientInformation))
            (jm_put_2 l_hashtable (slot-value (RegistrationConfiguration.jm_getInstance_0) 'f_NAME) l_registrationId)
            (jm_put_2 l_hashtable "message" (jm_get_0 (SpecialMessageUtil.jm_getInstance_0)))
            (jm_get_1 (XmlRpcRemoteLicenseRegistrationClient.jnew_1 l_abeClientInformation) l_hashtable)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (PreLogUtil.jm_putOE_4 "License Registration Exception" "LicenseRegistrationUtil" "License Registration" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "LicenseRegistrationUtil" "org.allbinary.logic.system.security.licensing.registration")

