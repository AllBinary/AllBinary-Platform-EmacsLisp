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
;;;; package org.allbinary

(defclass AllBinaryAndroidGameInitializationUtil (JObject)
  ())

(defun AllBinaryAndroidGameInitializationUtil.jnew_0 ()
  (let ((this (make-instance 'AllBinaryAndroidGameInitializationUtil)))
    (AllBinaryAndroidGameInitializationUtil.jinit_0 this)
    this))

(defun AllBinaryAndroidGameInitializationUtil.jinit_0 (this)
  this)

    
(defun AllBinaryAndroidGameInitializationUtil.jm_init_0 ()
  (let (l_resourceUtil l_androidResources l_licenseInitInfoUtil)
    (cl-block jreturn
        (setf l_resourceUtil (ResourceUtil.jm_getInstance_0))
        (setf l_androidResources (AndroidResources.jm_getInstance_0))
        (setf l_licenseInitInfoUtil (LicenseInitInfoUtil.jm_getInstance_0))
        (jm_addResource_2 l_resourceUtil (slot-value l_licenseInitInfoUtil 'f_INITFILENAME) (JR.str (slot-value (slot-value l_androidResources 'f_raw) 'f_licenseinitdata)))
        (jm_addResource_2 l_resourceUtil (slot-value (PartnerIdentifierFileUtil.jm_getInstance_0) 'f_FILE_NAME) (JR.str (slot-value (slot-value l_androidResources 'f_raw) 'f_partner)))
        (jm_addResource_2 l_resourceUtil (slot-value l_licenseInitInfoUtil 'f_ABOUT) (JR.str (slot-value (slot-value l_androidResources 'f_raw) 'f_about))))))


(JR.classPackage "AllBinaryAndroidGameInitializationUtil" "org.allbinary")

