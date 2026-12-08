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
;;;; package org.allbinary.input.automation.module

(defclass InputAutomationModuleFactoryFactory (JObject)
  ((f_logUtil :initform nil)
   (f_hashMap :initform nil)
   (f_defaultListModelHelper :initform nil)
   (f_helpSetListenerInterface :initform nil)))

    
(defun InputAutomationModuleFactoryFactory.jnew_2 (l_inputAutomationModuleConfigurations l_helpSetListenerInterface)
  (let ((this (make-instance 'InputAutomationModuleFactoryFactory)))
    (InputAutomationModuleFactoryFactory.jinit_2 this l_inputAutomationModuleConfigurations l_helpSetListenerInterface)
    this))

(defun InputAutomationModuleFactoryFactory.jinit_2 (this l_inputAutomationModuleConfigurations l_helpSetListenerInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
  (let (l_collection l_iterator l_inputAutomationModuleConfiguration)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_helpSetListenerInterface) l_helpSetListenerInterface)
        (setf (JR.lexicalField this 'f_defaultListModelHelper) (DefaultListModelHelper.jnew_0))
        (setf (JR.lexicalField this 'f_hashMap) (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (setf l_collection (jm_values_0 (jm_getHashMap_0 l_inputAutomationModuleConfigurations)))
        (setf l_iterator (jm_iterator_0 l_collection))
        (setf l_inputAutomationModuleConfiguration nil)
        (cl-block jbreak (while (jm_hasNext_0 l_iterator)
                (cl-block jcontinue
            (setf l_inputAutomationModuleConfiguration (jm_next_0 l_iterator))
            (jm_add_1 this l_inputAutomationModuleConfiguration))))
        (jm_initDefaultModelList_0 (JR.lexicalField this 'f_defaultListModelHelper))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.concat (JR.concat (JR.concat "Loaded " (JR.str (jm_size_0 (JR.lexicalField this 'f_hashMap)))) "/") (JR.str (jm_getSize_0 (jm_getListModel_0 (JR.lexicalField this 'f_defaultListModelHelper))))) " Input Automation Modules") this "Contructor")))
  this)

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this InputAutomationModuleFactoryFactory) l_inputAutomationModuleConfiguration)
  (let (l_inputAutomationModuleInterface l_helpSet l_helpSetEvent)
    (cl-block jreturn
        (setf l_inputAutomationModuleInterface (jm_getInputAutomationModuleInterface_0 l_inputAutomationModuleConfiguration))
        (jm_put_2 (JR.lexicalField this 'f_hashMap) (jm_getName_0 l_inputAutomationModuleConfiguration) l_inputAutomationModuleInterface)
        (jm_add_1 (JR.lexicalField this 'f_defaultListModelHelper) (jm_getName_0 l_inputAutomationModuleConfiguration))
        (setf l_helpSet (jm_getHelpSet_0 l_inputAutomationModuleInterface))
        (if (not (JavaHelpSetNotifier.jm_isNotified_1 l_helpSet))
            (progn
            (setf l_helpSetEvent (HelpSetEvent.jnew_3 this l_helpSet (HelpSetEvent.jstatic_HELPSET_ADDED)))
            (jm_helpSetAdded_1 (JR.lexicalField this 'f_helpSetListenerInterface) l_helpSetEvent))))))

    
(unless (fboundp 'jm_getListModel_0) (cl-defgeneric jm_getListModel_0 (this)))
(cl-defmethod jm_getListModel_0 ((this InputAutomationModuleFactoryFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getListModel_0 (JR.lexicalField this 'f_defaultListModelHelper))))))

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this InputAutomationModuleFactoryFactory) l_moduleName)
  (let (l_commonStrings l_inputAutomationModuleFactoryInterface)
    (cl-block jreturn
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Getting Module: " l_moduleName) this (slot-value l_commonStrings 'f_GET_INSTANCE))
        (setf l_inputAutomationModuleFactoryInterface (jm_get_1 (JR.lexicalField this 'f_hashMap) l_moduleName))
        (if (null l_inputAutomationModuleFactoryInterface)
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.concat "Module: " l_moduleName) " was null") this (slot-value l_commonStrings 'f_GET_INSTANCE))))
        (cl-return-from jreturn l_inputAutomationModuleFactoryInterface))))


(JR.classPackage "InputAutomationModuleFactoryFactory" "org.allbinary.input.automation.module")

