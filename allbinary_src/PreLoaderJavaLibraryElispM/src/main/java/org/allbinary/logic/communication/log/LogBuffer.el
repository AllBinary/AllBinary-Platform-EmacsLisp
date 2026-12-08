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
;;;; package org.allbinary.logic.communication.log

(defclass LogBuffer (JObject)
  ((f_logUtil :initform nil)
   (f_logEntryVector :initform nil)))

    
(defun LogBuffer.jnew_0 ()
  (let ((this (make-instance 'LogBuffer)))
    (LogBuffer.jinit_0 this)
    this))

(defun LogBuffer.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_logEntryVector) (BasicArrayListD.jnew_0))))
  this)

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this LogBuffer) l_log)
  (let ()
    (cl-block jreturn
        (jm_add_1 (JR.lexicalField this 'f_logEntryVector) l_log))))

    
(unless (fboundp 'jm_logAll_0) (cl-defgeneric jm_logAll_0 (this)))
(cl-defmethod jm_logAll_0 ((this LogBuffer))
  (let (l_size l_log l_index)
    (cl-block jreturn
        (setf l_size (jm_size_0 (JR.lexicalField this 'f_logEntryVector)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_log (jm_get_1 (JR.lexicalField this 'f_logEntryVector) l_index))
            (jm_putL_1 (JR.lexicalField this 'f_logUtil) l_log))
                (setf l_index (JR.i32 (+ l_index 1)))))))))


(JR.classPackage "LogBuffer" "org.allbinary.logic.communication.log")

