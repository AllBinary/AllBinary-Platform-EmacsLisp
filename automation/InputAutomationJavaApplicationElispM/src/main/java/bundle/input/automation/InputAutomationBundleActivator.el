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
;;;; package bundle.input.automation

(defclass InputAutomationBundleActivator (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)))

(JR.registerInterfaces (quote InputAutomationBundleActivator) (quote (BundleActivator InputAutomationBundleActivatorListenerInterface )))

(defvar InputAutomationBundleActivator.jcell_moduleManagementThread :jnone)
(defun InputAutomationBundleActivator.jstatic_moduleManagementThread ()
  (when (eq InputAutomationBundleActivator.jcell_moduleManagementThread :jnone) (setq InputAutomationBundleActivator.jcell_moduleManagementThread nil) (setq InputAutomationBundleActivator.jcell_moduleManagementThread nil))
  InputAutomationBundleActivator.jcell_moduleManagementThread)
(defun InputAutomationBundleActivator.jset_moduleManagementThread (value) (setq InputAutomationBundleActivator.jcell_moduleManagementThread value))
(gv-define-simple-setter InputAutomationBundleActivator.jstatic_moduleManagementThread InputAutomationBundleActivator.jset_moduleManagementThread)

(defvar InputAutomationBundleActivator.jcell_bundleContext :jnone)
(defun InputAutomationBundleActivator.jstatic_bundleContext ()
  (when (eq InputAutomationBundleActivator.jcell_bundleContext :jnone) (setq InputAutomationBundleActivator.jcell_bundleContext nil) (setq InputAutomationBundleActivator.jcell_bundleContext nil))
  InputAutomationBundleActivator.jcell_bundleContext)
(defun InputAutomationBundleActivator.jset_bundleContext (value) (setq InputAutomationBundleActivator.jcell_bundleContext value))
(gv-define-simple-setter InputAutomationBundleActivator.jstatic_bundleContext InputAutomationBundleActivator.jset_bundleContext)

(defun InputAutomationBundleActivator.jnew_0 ()
  (let ((this (make-instance 'InputAutomationBundleActivator)))
    (InputAutomationBundleActivator.jinit_0 this)
    this))

(defun InputAutomationBundleActivator.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
  this)

    
(defun InputAutomationBundleActivator.jm_getBundleContext_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (InputAutomationBundleActivator.jstatic_bundleContext)))))

    
(unless (fboundp 'jm_start_1) (cl-defgeneric jm_start_1 (this p1)))
(cl-defmethod jm_start_1 ((this InputAutomationBundleActivator) l_bundleContext)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START))
            (setf (InputAutomationBundleActivator.jstatic_bundleContext) l_bundleContext)
            (setf (InputAutomationBundleActivator.jstatic_moduleManagementThread) (Thread.jnew_1 (InputAutomationNewBundleRunnable.jnew_1 this)))
            (jm_start_0 (InputAutomationBundleActivator.jstatic_moduleManagementThread))
            (InputAutomationJFrame.jm_create_1 this)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) l_e)
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_registerAsService_0) (cl-defgeneric jm_registerAsService_0 (this)))
(cl-defmethod jm_registerAsService_0 ((this InputAutomationBundleActivator))
  (let ()
    (cl-block jreturn
        (OSGIActivatorUtil.jm_registerAsService_3 (jm_getBundleContext_0 this) (InputAutomationServiceFactory.jm_getInstance_0) (jm_getName_0 "InputAutomationConfigurationModuleChangeListener"))
        (OSGIActivatorUtil.jm_registerAsService_3 (jm_getBundleContext_0 this) (InputAutomationServiceFactory.jm_getInstance_0) (jm_getName_0 "InputAutomationRobotChangeListener")))))

    
(unless (fboundp 'jm_useServices_0) (cl-defgeneric jm_useServices_0 (this)))
(cl-defmethod jm_useServices_0 ((this InputAutomationBundleActivator))
  (let ()
    (cl-block jreturn
        (jm_process_0 (InputAutomationRobotServiceConsumer.jnew_1 (jm_getBundleContext_0 this)))
        (jm_process_0 (InputAutomationModuleServiceConsumer.jnew_1 (jm_getBundleContext_0 this))))))

    
(unless (fboundp 'jm_stop_1) (cl-defgeneric jm_stop_1 (this p1)))
(cl-defmethod jm_stop_1 ((this InputAutomationBundleActivator) l_context)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "stop")
        (if (not (null (InputAutomationJFrame.jm_getInstance_0)))
            (progn
            (InputAutomationJFrame.jm_destroy_0))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Nothing to stop" this "stop"))))))
(JR.inheritStatics "InputAutomationBundleActivator" "BundleActivator")
(JR.inheritStatics "InputAutomationBundleActivator" "InputAutomationBundleActivatorListenerInterface")


(JR.classPackage "InputAutomationBundleActivator" "bundle.input.automation")

