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
;;;; package org.allbinary.input.automation.module.osgi

(defclass InputAutomationModuleBundleActivator (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_inputAutomationModuleInterface :initform nil)
   (f_serviceFactory :initform nil)))

(JR.registerInterfaces (quote InputAutomationModuleBundleActivator) (quote (BundleActivator )))

    
(defun InputAutomationModuleBundleActivator.jnew_0 ()
  (let ((this (make-instance 'InputAutomationModuleBundleActivator)))
    (InputAutomationModuleBundleActivator.jinit_0 this)
    this))

(defun InputAutomationModuleBundleActivator.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
  (let ()
    (cl-block jreturn
        (jm_init_0 this)))
  this)

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this InputAutomationModuleBundleActivator))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getInputAutomationConfigurationModuleChangeListener_1) (cl-defgeneric jm_getInputAutomationConfigurationModuleChangeListener_1 (this p1)))
(cl-defmethod jm_getInputAutomationConfigurationModuleChangeListener_1 ((this InputAutomationModuleBundleActivator) l_context)
  (let (l_serviceReference l_inputAutomationConfigurationModuleChangeListener)
    (cl-block jreturn
        (setf l_serviceReference (jm_getServiceReference_1 l_context (jm_getName_0 "InputAutomationConfigurationModuleChangeListener")))
        (if (not (null l_serviceReference))
            (progn
            (setf l_inputAutomationConfigurationModuleChangeListener (jm_getService_1 l_context l_serviceReference))
            (if (null l_inputAutomationConfigurationModuleChangeListener)
                (progn
                (JR.throw (JR.newException "Exception" "No Service For ServiceReference"))))
            (cl-return-from jreturn l_inputAutomationConfigurationModuleChangeListener))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "No ServiceReference: " (jm_getName_0 "InputAutomationConfigurationModuleChangeListener")) this "addModules")
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_addModules_1) (cl-defgeneric jm_addModules_1 (this p1)))
(cl-defmethod jm_addModules_1 ((this InputAutomationModuleBundleActivator) l_context)
  (let (l_inputAutomationConfigurationModuleChangeListener l_inputAutomationConfigurationModuleChangeEvent l_index)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "addModules")
            (setf l_inputAutomationConfigurationModuleChangeListener (jm_getInputAutomationConfigurationModuleChangeListener_1 this l_context))
            (if (not (null l_inputAutomationConfigurationModuleChangeListener))
                (progn
                (progn
                    (setf l_index 0)
                    (cl-block jbreak (while (< l_index (length (jm_getInputAutomationModuleInterface_0 this)))
                        (cl-block jcontinue
                    (setf l_inputAutomationConfigurationModuleChangeEvent (InputAutomationConfigurationUtil.jm_getChangeEvent_1 (aref (jm_getInputAutomationModuleInterface_0 this) l_index)))
                    (jm_onAdd_1 l_inputAutomationConfigurationModuleChangeListener l_inputAutomationConfigurationModuleChangeEvent))
                        (setf l_index (JR.i32 (+ l_index 1))))))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "addModules"))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_registerAsService_1) (cl-defgeneric jm_registerAsService_1 (this p1)))
(cl-defmethod jm_registerAsService_1 ((this InputAutomationModuleBundleActivator) l_bundleContext)
  (let ()
    (cl-block jreturn
        (OSGIActivatorUtil.jm_registerAsService_3 l_bundleContext (jm_getServiceFactory_0 this) (jm_getName_0 "InputAutomationModuleServiceInterface")))))

    
(unless (fboundp 'jm_removeModules_1) (cl-defgeneric jm_removeModules_1 (this p1)))
(cl-defmethod jm_removeModules_1 ((this InputAutomationModuleBundleActivator) l_context)
  (let (l_inputAutomationConfigurationModuleChangeListener l_inputAutomationConfigurationModuleChangeEvent l_index)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "removeModules")
            (setf l_inputAutomationConfigurationModuleChangeListener (jm_getInputAutomationConfigurationModuleChangeListener_1 this l_context))
            (if (not (null l_inputAutomationConfigurationModuleChangeListener))
                (progn
                (progn
                    (setf l_index 0)
                    (cl-block jbreak (while (< l_index (length (jm_getInputAutomationModuleInterface_0 this)))
                        (cl-block jcontinue
                    (setf l_inputAutomationConfigurationModuleChangeEvent (InputAutomationConfigurationUtil.jm_getChangeEvent_1 (aref (jm_getInputAutomationModuleInterface_0 this) l_index)))
                    (jm_onRemove_1 l_inputAutomationConfigurationModuleChangeListener l_inputAutomationConfigurationModuleChangeEvent))
                        (setf l_index (JR.i32 (+ l_index 1))))))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "removeModules"))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_start_1) (cl-defgeneric jm_start_1 (this p1)))
(cl-defmethod jm_start_1 ((this InputAutomationModuleBundleActivator) l_context)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START))
        (jm_addModules_1 this l_context)
        (jm_registerAsService_1 this l_context))))

    
(unless (fboundp 'jm_stop_1) (cl-defgeneric jm_stop_1 (this p1)))
(cl-defmethod jm_stop_1 ((this InputAutomationModuleBundleActivator) l_context)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "stop")
        (jm_removeModules_1 this l_context))))

    
(unless (fboundp 'jm_getInputAutomationModuleInterface_0) (cl-defgeneric jm_getInputAutomationModuleInterface_0 (this)))
(cl-defmethod jm_getInputAutomationModuleInterface_0 ((this InputAutomationModuleBundleActivator))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_inputAutomationModuleInterface)))))

    
(unless (fboundp 'jm_setInputAutomationModuleInterface_1) (cl-defgeneric jm_setInputAutomationModuleInterface_1 (this p1)))
(cl-defmethod jm_setInputAutomationModuleInterface_1 ((this InputAutomationModuleBundleActivator) l_inputAutomationModuleInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_inputAutomationModuleInterface) l_inputAutomationModuleInterface))))

    
(unless (fboundp 'jm_getServiceFactory_0) (cl-defgeneric jm_getServiceFactory_0 (this)))
(cl-defmethod jm_getServiceFactory_0 ((this InputAutomationModuleBundleActivator))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_serviceFactory)))))

    
(unless (fboundp 'jm_setServiceFactory_1) (cl-defgeneric jm_setServiceFactory_1 (this p1)))
(cl-defmethod jm_setServiceFactory_1 ((this InputAutomationModuleBundleActivator) l_serviceObject)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_serviceFactory) l_serviceObject))))
(JR.inheritStatics "InputAutomationModuleBundleActivator" "BundleActivator")


(JR.classPackage "InputAutomationModuleBundleActivator" "org.allbinary.input.automation.module.osgi")

