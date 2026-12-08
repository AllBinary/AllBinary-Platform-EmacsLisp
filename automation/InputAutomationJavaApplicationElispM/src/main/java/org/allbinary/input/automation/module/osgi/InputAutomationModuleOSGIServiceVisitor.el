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

(defclass InputAutomationModuleOSGIServiceVisitor (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)))

(JR.registerInterfaces (quote InputAutomationModuleOSGIServiceVisitor) (quote (OSGIServiceVisitorInterface )))

    
(defun InputAutomationModuleOSGIServiceVisitor.jnew_0 ()
  (let ((this (make-instance 'InputAutomationModuleOSGIServiceVisitor)))
    (InputAutomationModuleOSGIServiceVisitor.jinit_0 this)
    this))

(defun InputAutomationModuleOSGIServiceVisitor.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(JR.defmethod jm_visit_1 ((this InputAutomationModuleOSGIServiceVisitor) l_anyType)
  (JR.overload (list
    (list (lambda ( l_anyType) 
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_visit_1 this l_anyType))))) (list "L:Any"))
    (list (lambda ( l_osgiServiceInterface) 
  (let (l_inputAutomationModuleService l_inputAutomationModuleInterfaceArray l_index)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_inputAutomationModuleService l_osgiServiceInterface)
            (setf l_inputAutomationModuleInterfaceArray (jm_getInputAutomationModuleInterfaceArray_0 l_inputAutomationModuleService))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index (length l_inputAutomationModuleInterfaceArray))
                    (cl-block jcontinue
                (jm_onAdd_1 (InputAutomationJFrame.jm_getInstance_0) (InputAutomationConfigurationUtil.jm_getChangeEvent_1 (aref l_inputAutomationModuleInterfaceArray l_index))))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (cl-return-from jreturn t)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "visit" l_e)
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught))))))))) (list "L:OSGIServiceInterface"))) l_anyType))

    (JR.inheritStatics "InputAutomationModuleOSGIServiceVisitor" "OSGIServiceVisitorInterface")


(JR.classPackage "InputAutomationModuleOSGIServiceVisitor" "org.allbinary.input.automation.module.osgi")

