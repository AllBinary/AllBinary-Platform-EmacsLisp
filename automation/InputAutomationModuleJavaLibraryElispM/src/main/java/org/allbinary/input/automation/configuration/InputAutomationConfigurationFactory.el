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

(defclass InputAutomationConfigurationFactory (JObject)
  ((f_logUtil :initform nil)
   (f_inputAutomationConfiguration :initform nil)))

(defvar InputAutomationConfigurationFactory.jcell_instance :jnone)
(defun InputAutomationConfigurationFactory.jstatic_instance ()
  (when (eq InputAutomationConfigurationFactory.jcell_instance :jnone) (setq InputAutomationConfigurationFactory.jcell_instance nil) (setq InputAutomationConfigurationFactory.jcell_instance (InputAutomationConfigurationFactory.jnew_0)))
  InputAutomationConfigurationFactory.jcell_instance)
(defun InputAutomationConfigurationFactory.jset_instance (value) (setq InputAutomationConfigurationFactory.jcell_instance value))
(gv-define-simple-setter InputAutomationConfigurationFactory.jstatic_instance InputAutomationConfigurationFactory.jset_instance)

    
(defun InputAutomationConfigurationFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (InputAutomationConfigurationFactory.jstatic_instance)))))

    
(defun InputAutomationConfigurationFactory.jnew_0 ()
  (let ((this (make-instance 'InputAutomationConfigurationFactory)))
    (InputAutomationConfigurationFactory.jinit_0 this)
    this))

(defun InputAutomationConfigurationFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_inputAutomationConfiguration) nil)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_init_1) (cl-defgeneric jm_init_1 (this p1)))
(cl-defmethod jm_init_1 ((this InputAutomationConfigurationFactory) l_abeClientInformation)
  (let (l_logUtil l_commonStrings l_INPUT_AUTOMATION_CONFIGURATION l_file l_jaxbContext l_unmarshaller l_root l_inputAutomationModuleConfigurationList l_size l_inputAutomationModuleConfiguration l_index)
    (cl-block jreturn
        (setf l_logUtil (LogUtil.jm_getInstance_0))
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (setf l_INPUT_AUTOMATION_CONFIGURATION "InputAutomationConfiguration")
        (setf l_file (InputAutomationConfiguration.jm_getFile_0))
        (if (jm_isFile_0 l_file)
            (progn
            (jm_putF_3 l_logUtil "LoadingConfiguration" l_INPUT_AUTOMATION_CONFIGURATION (slot-value l_commonStrings 'f_INIT))
            (setf l_jaxbContext (JAXBContext.jm_newInstance_1 "InputAutomationConfiguration"))
            (setf l_unmarshaller (jm_createUnmarshaller_0 l_jaxbContext))
            (setf l_root (jm_unmarshal_2 l_unmarshaller (StreamSource.jnew_1 (FileInputStream.jnew_1 l_file)) "InputAutomationConfiguration"))
            (setf (JR.lexicalField this 'f_inputAutomationConfiguration) (jm_getValue_0 l_root))
            (setf l_inputAutomationModuleConfigurationList (jm_getInputAutomationModuleConfigurationList_0 (JR.lexicalField this 'f_inputAutomationConfiguration)))
            (jm_putF_3 l_logUtil (JR.concat (JR.concat (JR.concat "isInstalled: " (JR.boolean (jm_isInstalled_0 (JR.lexicalField this 'f_inputAutomationConfiguration)))) " inputAutomationModuleConfigurationList: ") (JR.str l_inputAutomationModuleConfigurationList)) l_INPUT_AUTOMATION_CONFIGURATION (slot-value l_commonStrings 'f_INIT))
            (if (not (null l_inputAutomationModuleConfigurationList))
                (progn
                (setf l_size (jm_size_0 l_inputAutomationModuleConfigurationList))
                (setf l_inputAutomationModuleConfiguration nil)
                (progn
                    (setf l_index 0)
                    (cl-block jbreak (while (< l_index l_size)
                        (cl-block jcontinue
                    (setf l_inputAutomationModuleConfiguration (jm_get_1 l_inputAutomationModuleConfigurationList l_index))
                    (jm_init_1 l_inputAutomationModuleConfiguration l_abeClientInformation))
                        (setf l_index (JR.i32 (+ l_index 1))))))))
            (jm_putF_3 l_logUtil "LoadedConfiguration" l_INPUT_AUTOMATION_CONFIGURATION (slot-value l_commonStrings 'f_INIT)))
            (progn
            (jm_putF_3 l_logUtil "New Configuration" l_INPUT_AUTOMATION_CONFIGURATION (slot-value l_commonStrings 'f_INIT))
            (setf (JR.lexicalField this 'f_inputAutomationConfiguration) (InputAutomationConfiguration.jnew_0)))))))


(JR.classPackage "InputAutomationConfigurationFactory" "org.allbinary.input.automation.configuration")

