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
;;;; package org.allbinary.input.automation.module.generic

(defclass CaptureWorkerUtil (JObject)
  ((f_logUtil :initform nil)))

    
(defun CaptureWorkerUtil.jnew_0 ()
  (let ((this (make-instance 'CaptureWorkerUtil)))
    (CaptureWorkerUtil.jinit_0 this)
    this))

(defun CaptureWorkerUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun CaptureWorkerUtil.jm_processProfileActionConditions_2 (l_vector l_frame)
  (let (l_logUtil l_commonStrings l_size l_profileActionConditionInterface l_index)
    (cl-block jreturn
        (setf l_logUtil (LogUtil.jm_getInstance_0))
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (jm_putF_3 l_logUtil (slot-value l_commonStrings 'f_START) "CaptureWorkerUtil" "processProfileActionConditions")
        (setf l_size (jm_size_0 l_vector))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_profileActionConditionInterface (jm_get_1 l_vector l_index))
            (if (jm_shouldProcess_1 l_profileActionConditionInterface l_frame)
                (progn
                (jm_process_1 l_profileActionConditionInterface l_frame))
                (progn
                nil)))
                (setf l_index (JR.i32 (+ l_index 1)))))))))


(JR.classPackage "CaptureWorkerUtil" "org.allbinary.input.automation.module.generic")

