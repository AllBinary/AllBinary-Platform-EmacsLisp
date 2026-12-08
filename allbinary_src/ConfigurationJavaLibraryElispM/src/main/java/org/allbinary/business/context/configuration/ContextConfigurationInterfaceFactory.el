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
;;;; package org.allbinary.business.context.configuration

(defclass ContextConfigurationInterfaceFactory (JObject)
  ())

(defvar ContextConfigurationInterfaceFactory.jcell_instance :jnone)
(defun ContextConfigurationInterfaceFactory.jstatic_instance ()
  (when (eq ContextConfigurationInterfaceFactory.jcell_instance :jnone) (setq ContextConfigurationInterfaceFactory.jcell_instance nil) (setq ContextConfigurationInterfaceFactory.jcell_instance (ContextConfigurationInterfaceFactory.jnew_0)))
  ContextConfigurationInterfaceFactory.jcell_instance)
(defun ContextConfigurationInterfaceFactory.jset_instance (value) (setq ContextConfigurationInterfaceFactory.jcell_instance value))
(gv-define-simple-setter ContextConfigurationInterfaceFactory.jstatic_instance ContextConfigurationInterfaceFactory.jset_instance)

    
(defun ContextConfigurationInterfaceFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ContextConfigurationInterfaceFactory.jstatic_instance)))))

    
(defun ContextConfigurationInterfaceFactory.jnew_0 ()
  (let ((this (make-instance 'ContextConfigurationInterfaceFactory)))
    (ContextConfigurationInterfaceFactory.jinit_0 this)
    this))

(defun ContextConfigurationInterfaceFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(JR.defmethod jm_getInstance_1 ((this ContextConfigurationInterfaceFactory) l_document)
  (JR.overload (list
    (list (lambda ( l_document) 
  (let (l_contextConfigurationData l_contextConfigurationNode)
    (cl-block jreturn
        (setf l_contextConfigurationData (ContextConfigurationData.jm_getInstance_0))
        (setf l_contextConfigurationNode (DomSearchHelper.jm_getNode_2 (slot-value l_contextConfigurationData 'f_NAME) (jm_getChildNodes_0 l_document)))
        (cl-return-from jreturn (jm_getContextConfigurationInterface_0 (ContextConfigurationView.jnew_1 l_contextConfigurationNode)))))) (list "L:Document"))
    (list (lambda ( l_contextName) 
  (let (l_abPath l_contextConfigurationData l_documentString l_document)
    (cl-block jreturn
        (setf l_abPath (ContextConfigurationPathUtil.jm_getAbPath_1 l_contextName))
        (setf l_contextConfigurationData (ContextConfigurationData.jm_getInstance_0))
        (setf l_documentString (jm_get_1 (CryptFileReader.jnew_2 (slot-value l_contextConfigurationData 'f_UNCRYPTED_EXTENSION) (slot-value l_contextConfigurationData 'f_ENCRYPTED_EXTENSION)) l_abPath))
        (setf l_document (DomDocumentHelper.jm_create_1 l_documentString))
        (cl-return-from jreturn (jm_getInstance_1 this l_document))))) (list "S"))) l_document))

    

(JR.classPackage "ContextConfigurationInterfaceFactory" "org.allbinary.business.context.configuration")

