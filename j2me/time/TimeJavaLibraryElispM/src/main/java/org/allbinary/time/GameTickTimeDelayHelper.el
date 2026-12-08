;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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
;;;; package org.allbinary.time

(defclass GameTickTimeDelayHelper (JObject)
  ((f_timeDelta :initform 0)
   (f_startTime :initform 0)
   (f_lastStartTime :initform 0)))

    
(defun GameTickTimeDelayHelper.jnew_1 (l_startTime)
  (let ((this (make-instance 'GameTickTimeDelayHelper)))
    (GameTickTimeDelayHelper.jinit_1 this l_startTime)
    this))

(defun GameTickTimeDelayHelper.jinit_1 (this l_startTime)
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_startTime) l_startTime)
        (setf (JR.lexicalField this 'f_lastStartTime) 0)))
  this)

    
(unless (fboundp 'jm_setStartTime_0) (cl-defgeneric jm_setStartTime_0 (this)))
(cl-defmethod jm_setStartTime_0 ((this GameTickTimeDelayHelper))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_startTime) (JR.currentTimeMillis))
        (cl-return-from jreturn (JR.lexicalField this 'f_startTime)))))

    
(unless (fboundp 'jm_loop_0) (cl-defgeneric jm_loop_0 (this)))
(cl-defmethod jm_loop_0 ((this GameTickTimeDelayHelper))
  (let ()
    (cl-block jreturn
        (if (= (JR.lexicalField this 'f_lastStartTime) (Long.jstatic_MIN_VALUE))
            (progn
            (setf (JR.lexicalField this 'f_timeDelta) 0))
            (progn
            (setf (JR.lexicalField this 'f_timeDelta) (JR.i64 (- (JR.currentTimeMillis) (JR.lexicalField this 'f_lastStartTime)))))))))

    
(unless (fboundp 'jm_getTimeFromStart_0) (cl-defgeneric jm_getTimeFromStart_0 (this)))
(cl-defmethod jm_getTimeFromStart_0 ((this GameTickTimeDelayHelper))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i64 (- (JR.lexicalField this 'f_startTime) (JR.lexicalField this 'f_lastStartTime)))))))


(JR.classPackage "GameTickTimeDelayHelper" "org.allbinary.time")

