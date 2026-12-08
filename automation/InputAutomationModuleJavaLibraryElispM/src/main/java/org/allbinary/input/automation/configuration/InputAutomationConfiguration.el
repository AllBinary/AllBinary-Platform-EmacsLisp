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
;;;; package org.allbinary.input.automation.configuration

;name="inputAutomationConfiguration", 
(defclass InputAutomationConfiguration (JObject)
  ((f_logUtil :initform nil)
   (f_installed :initform nil)
   (f_inputAutomationModuleConfigurationList :initform nil)))

(defvar InputAutomationConfiguration.jcell_FILENAME :jnone)
(defun InputAutomationConfiguration.jstatic_FILENAME ()
  (when (eq InputAutomationConfiguration.jcell_FILENAME :jnone) (setq InputAutomationConfiguration.jcell_FILENAME nil) (setq InputAutomationConfiguration.jcell_FILENAME "InputAutomationConfig.xml"))
  InputAutomationConfiguration.jcell_FILENAME)
(defun InputAutomationConfiguration.jset_FILENAME (value) (setq InputAutomationConfiguration.jcell_FILENAME value))
(gv-define-simple-setter InputAutomationConfiguration.jstatic_FILENAME InputAutomationConfiguration.jset_FILENAME)

    
(defun InputAutomationConfiguration.jnew_0 ()
  (let ((this (make-instance 'InputAutomationConfiguration)))
    (InputAutomationConfiguration.jinit_0 this)
    this))

(defun InputAutomationConfiguration.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun InputAutomationConfiguration.jm_getFile_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (File.jnew_1 (InputAutomationConfiguration.jstatic_FILENAME))))))

    
(unless (fboundp 'jm_isInstalled_0) (cl-defgeneric jm_isInstalled_0 (this)))
(cl-defmethod jm_isInstalled_0 ((this InputAutomationConfiguration))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_installed)))))

    
(unless (fboundp 'jm_setInstalled_1) (cl-defgeneric jm_setInstalled_1 (this p1)))
(cl-defmethod jm_setInstalled_1 ((this InputAutomationConfiguration) l_installed)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_installed) l_installed)
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Installed: " (JR.boolean l_installed)) this "setIntalled"))))

    
(unless (fboundp 'jm_getInputAutomationModuleConfigurationList_0) (cl-defgeneric jm_getInputAutomationModuleConfigurationList_0 (this)))
(cl-defmethod jm_getInputAutomationModuleConfigurationList_0 ((this InputAutomationConfiguration))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_inputAutomationModuleConfigurationList)))))

    
(unless (fboundp 'jm_save_0) (cl-defgeneric jm_save_0 (this)))
(cl-defmethod jm_save_0 ((this InputAutomationConfiguration))
  (let (l_document l_file l_jaxbContext l_marshaller)
    (cl-block jreturn
        (setf l_document (DomDocumentHelper.jm_create_0))
        (setf l_file (File.jnew_1 (InputAutomationConfiguration.jstatic_FILENAME)))
        (jm_copy_2 (FileUtil.jm_getInstance_0) (AbPath.jnew_2 (jm_getAbsolutePath_0 l_file) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)) (AbPath.jnew_2 (JR.concat (jm_getAbsolutePath_0 l_file) ".bak.xml") (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))
        (setf l_jaxbContext (JAXBContext.jm_newInstance_1 "InputAutomationConfiguration"))
        (setf l_marshaller (jm_createMarshaller_0 l_jaxbContext))
        (jm_setProperty_2 l_marshaller (Marshaller.jstatic_JAXB_FORMATTED_OUTPUT) t)
        (jm_marshal_2 l_marshaller this l_document)
        (DomDocumentFileHelper.jm_save_2 (FileWrapperUtil.jm_wrapFile_1 l_file) l_document))))


(JR.classPackage "InputAutomationConfiguration" "org.allbinary.input.automation.configuration")

