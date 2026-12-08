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

(defclass InputAutomationRobotOSGIServiceVisitor (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)))

(JR.registerInterfaces (quote InputAutomationRobotOSGIServiceVisitor) (quote (OSGIServiceVisitorInterface )))

    
(defun InputAutomationRobotOSGIServiceVisitor.jnew_0 ()
  (let ((this (make-instance 'InputAutomationRobotOSGIServiceVisitor)))
    (InputAutomationRobotOSGIServiceVisitor.jinit_0 this)
    this))

(defun InputAutomationRobotOSGIServiceVisitor.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(JR.defmethod jm_visit_1 ((this InputAutomationRobotOSGIServiceVisitor) l_anyType)
  (JR.overload (list
    (list (lambda ( l_anyType) 
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_visit_1 this l_anyType))))) (list "L:Any"))
    (list (lambda ( l_osgiServiceInterface) 
  (let (l_inputAutomationRobotServiceInterface l_inputRobotInterfaceArray l_index)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "visit")
            (setf l_inputAutomationRobotServiceInterface l_osgiServiceInterface)
            (setf l_inputRobotInterfaceArray (jm_getInputRobotInterfaceArray_0 l_inputAutomationRobotServiceInterface))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index (length l_inputRobotInterfaceArray))
                    (cl-block jcontinue
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Adding: " (jm_getName_0 (aref l_inputRobotInterfaceArray l_index))) this "visit")
                (jm_add_1 (InputRobotFactory.jm_getInstance_0) (aref l_inputRobotInterfaceArray l_index)))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (cl-return-from jreturn t)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "visit" l_e)
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught))))))))) (list "L:OSGIServiceInterface"))) l_anyType))

    (JR.inheritStatics "InputAutomationRobotOSGIServiceVisitor" "OSGIServiceVisitorInterface")


(JR.classPackage "InputAutomationRobotOSGIServiceVisitor" "org.allbinary.input.automation.robot.osgi")

