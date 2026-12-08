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

(defclass TestInputAutomationActionWorker (AbstractInputAutomationWorker)
  ((f_logUtil :initform nil)
   (f_sleep :initform 0)))

    
(defun TestInputAutomationActionWorker.jnew_4 (l_sleep l_inputAutomationActionInterface l_imageComparatorConstraintsInterface l_motionRectangleConstraintsInterface)
  (let ((this (make-instance 'TestInputAutomationActionWorker)))
    (TestInputAutomationActionWorker.jinit_4 this l_sleep l_inputAutomationActionInterface l_imageComparatorConstraintsInterface l_motionRectangleConstraintsInterface)
    this))

(defun TestInputAutomationActionWorker.jinit_4 (this l_sleep l_inputAutomationActionInterface l_imageComparatorConstraintsInterface l_motionRectangleConstraintsInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AbstractInputAutomationWorker" 1 this l_inputAutomationActionInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
     nil)
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) "BasicTestAttackWorder" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
        (setf (JR.lexicalField this 'f_sleep) l_sleep)))
  this)

    
(unless (fboundp 'jm_processBetweenWorkers_0) (cl-defgeneric jm_processBetweenWorkers_0 (this)))
(cl-defmethod jm_processBetweenWorkers_0 ((this TestInputAutomationActionWorker))
  (let ()
    (cl-block jreturn
        (Thread.jm_sleep_1 2000))))

    
(unless (fboundp 'jm_process_0) (cl-defgeneric jm_process_0 (this)))
(cl-defmethod jm_process_0 ((this TestInputAutomationActionWorker))
  (let (l_hashtable l_set l_inputTypeNameArray l_size l_inputTypeNameString l_robot l_index)
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))
        (setf l_hashtable (jm_get_0 (InputRobotFactory.jm_getInstance_0)))
        (setf l_set (jm_keySet_0 l_hashtable))
        (setf l_inputTypeNameArray (jm_toArray_0 l_set))
        (setf l_size (length l_inputTypeNameArray))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_inputTypeNameString (aref l_inputTypeNameArray l_index))
            (setf l_robot (jm_get_1 l_hashtable l_inputTypeNameString))
            (if (> (JR.lexicalField this 'f_sleep) 0)
                (progn
                (Thread.jm_sleep_1 (JR.lexicalField this 'f_sleep)))))
                (setf l_index (JR.i32 (+ l_index 1)))))))))
(JR.inheritStatics "TestInputAutomationActionWorker" "AbstractInputAutomationWorker")


(JR.classPackage "TestInputAutomationActionWorker" "org.allbinary.input.automation.module")

