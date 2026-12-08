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
;;;; package org.allbinary.business.user.modules.configuration

(defclass UserConfigurationInterfaceFactory (JObject)
  ())

(defvar UserConfigurationInterfaceFactory.jcell_configurationName :jnone)
(defun UserConfigurationInterfaceFactory.jstatic_configurationName ()
  (when (eq UserConfigurationInterfaceFactory.jcell_configurationName :jnone) (setq UserConfigurationInterfaceFactory.jcell_configurationName nil) (setq UserConfigurationInterfaceFactory.jcell_configurationName "DefaultUserConfiguration"))
  UserConfigurationInterfaceFactory.jcell_configurationName)
(defun UserConfigurationInterfaceFactory.jset_configurationName (value) (setq UserConfigurationInterfaceFactory.jcell_configurationName value))
(gv-define-simple-setter UserConfigurationInterfaceFactory.jstatic_configurationName UserConfigurationInterfaceFactory.jset_configurationName)

    
(defun UserConfigurationInterfaceFactory.jnew_0 ()
  (let ((this (make-instance 'UserConfigurationInterfaceFactory)))
    (UserConfigurationInterfaceFactory.jinit_0 this)
    this))

(defun UserConfigurationInterfaceFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun UserConfigurationInterfaceFactory.jm_getInstance_1__1 (l_document)
  (let (l_configurationNode)
    (cl-block jreturn
        (setf l_configurationNode (DomSearchHelper.jm_getNode_2 (UserConfigurationData.jstatic_NAME) (jm_getChildNodes_0 l_document)))
        (cl-return-from jreturn (jm_getUserConfigurationInterface_0 (UserConfigurationView.jnew_1 l_configurationNode))))))

    
(defun UserConfigurationInterfaceFactory.jm_getInstance_1__2 (l_userRole)
  (let (l_abPath l_documentString l_document)
    (cl-block jreturn
        (setf l_abPath (AbPath.jnew_2 (JR.concat (URLGLOBALS.jm_getMainPath_0) (slot-value (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0) 'f_USERCONFIGURATIONPATH)) (JR.concat (JR.concat (JR.concat (UserConfigurationInterfaceFactory.jstatic_configurationName) (jm_toString_0 l_userRole)) (slot-value (AbPathData.jm_getInstance_0) 'f_EXTENSION_SEP)) (UserConfigurationData.jstatic_UNCRYPTED_EXTENSION))))
        (setf l_documentString (jm_get_1 (CryptFileReader.jnew_2 (UserConfigurationData.jstatic_UNCRYPTED_EXTENSION) (UserConfigurationData.jstatic_ENCRYPTED_EXTENSION)) l_abPath))
        (setf l_document (DomDocumentHelper.jm_create_1 l_documentString))
        (cl-return-from jreturn (UserConfigurationInterfaceFactory.jm_getInstance_1 l_document)))))

(defun UserConfigurationInterfaceFactory.jm_getInstance_1 (l_userRole)
  (JR.overload (list
    (list (function UserConfigurationInterfaceFactory.jm_getInstance_1__1) (list "L:Document"))
    (list (function UserConfigurationInterfaceFactory.jm_getInstance_1__2) (list "L:UserRole"))) l_userRole))

    
(defun UserConfigurationInterfaceFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (UserConfiguration.jnew_0)))))


(JR.classPackage "UserConfigurationInterfaceFactory" "org.allbinary.business.user.modules.configuration")

