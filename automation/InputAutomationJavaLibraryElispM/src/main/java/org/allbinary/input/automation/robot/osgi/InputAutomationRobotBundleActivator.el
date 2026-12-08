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
;;;; package org.allbinary.input.automation.robot.osgi

(defclass InputAutomationRobotBundleActivator (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_inputRobotInterface :initform nil)
   (f_serviceFactory :initform nil)))

(JR.registerInterfaces (quote InputAutomationRobotBundleActivator) (quote (BundleActivator )))

    
(defun InputAutomationRobotBundleActivator.jnew_0 ()
  (let ((this (make-instance 'InputAutomationRobotBundleActivator)))
    (InputAutomationRobotBundleActivator.jinit_0 this)
    this))

(defun InputAutomationRobotBundleActivator.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
  (let ()
    (cl-block jreturn
        (jm_init_0 this)))
  this)

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this InputAutomationRobotBundleActivator))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_registerAsService_1) (cl-defgeneric jm_registerAsService_1 (this p1)))
(cl-defmethod jm_registerAsService_1 ((this InputAutomationRobotBundleActivator) l_bundleContext)
  (let ()
    (cl-block jreturn
        (OSGIActivatorUtil.jm_registerAsService_3 l_bundleContext (jm_getServiceFactory_0 this) (jm_getName_0 "InputAutomationRobotServiceInterface")))))

    
(unless (fboundp 'jm_getInputAutomationRobotChangeListener_1) (cl-defgeneric jm_getInputAutomationRobotChangeListener_1 (this p1)))
(cl-defmethod jm_getInputAutomationRobotChangeListener_1 ((this InputAutomationRobotBundleActivator) l_context)
  (let (l_serviceReference l_inputAutomationRobotChangeListener)
    (cl-block jreturn
        (setf l_serviceReference (jm_getServiceReference_1 l_context (jm_getName_0 "InputAutomationRobotChangeListener")))
        (if (not (null l_serviceReference))
            (progn
            (setf l_inputAutomationRobotChangeListener (jm_getService_1 l_context l_serviceReference))
            (if (null l_inputAutomationRobotChangeListener)
                (progn
                (JR.throw (JR.newException "Exception" "No Service For ServiceReference"))))
            (cl-return-from jreturn l_inputAutomationRobotChangeListener))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "No ServiceReference: " (jm_getName_0 "InputAutomationRobotChangeListener")) this "getInputAutomationRobotChangeListener")
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_addRobots_1) (cl-defgeneric jm_addRobots_1 (this p1)))
(cl-defmethod jm_addRobots_1 ((this InputAutomationRobotBundleActivator) l_context)
  (let (l_inputAutomationRobotChangeListener l_inputAutomationRobotChangeEvent l_index)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "addRobots")
            (setf l_inputAutomationRobotChangeListener (jm_getInputAutomationRobotChangeListener_1 this l_context))
            (if (not (null l_inputAutomationRobotChangeListener))
                (progn
                (progn
                    (setf l_index 0)
                    (cl-block jbreak (while (< l_index (length (jm_getInputRobotInterface_0 this)))
                        (cl-block jcontinue
                    (setf l_inputAutomationRobotChangeEvent (InputAutomationRobotUtil.jm_getChangeEvent_1 (aref (jm_getInputRobotInterface_0 this) l_index)))
                    (jm_onAdd_1 l_inputAutomationRobotChangeListener l_inputAutomationRobotChangeEvent))
                        (setf l_index (JR.i32 (+ l_index 1))))))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "addModules"))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_removeRobots_1) (cl-defgeneric jm_removeRobots_1 (this p1)))
(cl-defmethod jm_removeRobots_1 ((this InputAutomationRobotBundleActivator) l_context)
  (let (l_inputAutomationRobotChangeListener l_inputAutomationRobotChangeEvent l_index)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "removeRobots")
            (setf l_inputAutomationRobotChangeListener (jm_getInputAutomationRobotChangeListener_1 this l_context))
            (if (not (null l_inputAutomationRobotChangeListener))
                (progn
                (progn
                    (setf l_index 0)
                    (cl-block jbreak (while (< l_index (length (jm_getInputRobotInterface_0 this)))
                        (cl-block jcontinue
                    (setf l_inputAutomationRobotChangeEvent (InputAutomationRobotUtil.jm_getChangeEvent_1 (aref (jm_getInputRobotInterface_0 this) l_index)))
                    (jm_onRemove_1 l_inputAutomationRobotChangeListener l_inputAutomationRobotChangeEvent))
                        (setf l_index (JR.i32 (+ l_index 1))))))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "removeRobots"))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_start_1) (cl-defgeneric jm_start_1 (this p1)))
(cl-defmethod jm_start_1 ((this InputAutomationRobotBundleActivator) l_context)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START))
        (jm_addRobots_1 this l_context)
        (jm_registerAsService_1 this l_context))))

    
(unless (fboundp 'jm_stop_1) (cl-defgeneric jm_stop_1 (this p1)))
(cl-defmethod jm_stop_1 ((this InputAutomationRobotBundleActivator) l_context)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Stop" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START))
        (jm_removeRobots_1 this l_context))))

    
(unless (fboundp 'jm_getServiceFactory_0) (cl-defgeneric jm_getServiceFactory_0 (this)))
(cl-defmethod jm_getServiceFactory_0 ((this InputAutomationRobotBundleActivator))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_serviceFactory)))))

    
(unless (fboundp 'jm_setServiceFactory_1) (cl-defgeneric jm_setServiceFactory_1 (this p1)))
(cl-defmethod jm_setServiceFactory_1 ((this InputAutomationRobotBundleActivator) l_serviceObject)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_serviceFactory) l_serviceObject))))

    
(unless (fboundp 'jm_getInputRobotInterface_0) (cl-defgeneric jm_getInputRobotInterface_0 (this)))
(cl-defmethod jm_getInputRobotInterface_0 ((this InputAutomationRobotBundleActivator))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_inputRobotInterface)))))

    
(unless (fboundp 'jm_setInputRobotInterface_1) (cl-defgeneric jm_setInputRobotInterface_1 (this p1)))
(cl-defmethod jm_setInputRobotInterface_1 ((this InputAutomationRobotBundleActivator) l_inputRobotInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_inputRobotInterface) l_inputRobotInterface))))
(JR.inheritStatics "InputAutomationRobotBundleActivator" "BundleActivator")


(JR.classPackage "InputAutomationRobotBundleActivator" "org.allbinary.input.automation.robot.osgi")

