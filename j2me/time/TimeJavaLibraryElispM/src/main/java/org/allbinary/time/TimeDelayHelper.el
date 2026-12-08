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
;;;; package org.allbinary.time

(defclass TimeDelayHelper (JObject)
  ((f_startTime :initform 0)
   (f_elapsedTimeAtPause :initform 0)
   (f_delay :initform 0)))

    
(defun TimeDelayHelper.jnew_1 (l_delay)
  (let ((this (make-instance 'TimeDelayHelper)))
    (TimeDelayHelper.jinit_1 this l_delay)
    this))

(defun TimeDelayHelper.jinit_1 (this l_delay)
    (setf (slot-value this 'f_startTime) (JR.i64 (JR.i32 (- 1))))
    (setf (slot-value this 'f_elapsedTimeAtPause) (Long.jstatic_MIN_VALUE))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_delay) l_delay)
        (jm_setStartTimeTNT_0 this)))
  this)

    
(unless (fboundp 'jm_isTimeTNT_0) (cl-defgeneric jm_isTimeTNT_0 (this)))
(cl-defmethod jm_isTimeTNT_0 ((this TimeDelayHelper))
  (let (l_currentTime)
    (cl-block jreturn
        (setf l_currentTime (JR.currentTimeMillis))
        (if (> (JR.i64 (- l_currentTime (JR.lexicalField this 'f_startTime))) (JR.i64 (JR.lexicalField this 'f_delay)))
            (progn
            (setf (JR.lexicalField this 'f_startTime) l_currentTime)
            (cl-return-from jreturn t)))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_isTimeSinceTNT_1) (cl-defgeneric jm_isTimeSinceTNT_1 (this p1)))
(cl-defmethod jm_isTimeSinceTNT_1 ((this TimeDelayHelper) l_delay)
  (let (l_currentTime)
    (cl-block jreturn
        (setf l_currentTime (JR.currentTimeMillis))
        (if (> (JR.i64 (- l_currentTime (JR.lexicalField this 'f_startTime))) (JR.i64 l_delay))
            (progn
            (setf (JR.lexicalField this 'f_startTime) l_currentTime)
            (cl-return-from jreturn t)))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_isTime_1) (cl-defgeneric jm_isTime_1 (this p1)))
(cl-defmethod jm_isTime_1 ((this TimeDelayHelper) l_currentTime)
  (let ()
    (cl-block jreturn
        (if (> (JR.i64 (- l_currentTime (JR.lexicalField this 'f_startTime))) (JR.i64 (JR.lexicalField this 'f_delay)))
            (progn
            (setf (JR.lexicalField this 'f_startTime) l_currentTime)
            (cl-return-from jreturn t)))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_isTimeWithoutReset_1) (cl-defgeneric jm_isTimeWithoutReset_1 (this p1)))
(cl-defmethod jm_isTimeWithoutReset_1 ((this TimeDelayHelper) l_currentTime)
  (let ()
    (cl-block jreturn
        (if (> (JR.i64 (- l_currentTime (JR.lexicalField this 'f_startTime))) (JR.i64 (JR.lexicalField this 'f_delay)))
            (progn
            (cl-return-from jreturn t)))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_isTimeSince_2) (cl-defgeneric jm_isTimeSince_2 (this p1 p2)))
(cl-defmethod jm_isTimeSince_2 ((this TimeDelayHelper) l_delay l_currentTime)
  (let ()
    (cl-block jreturn
        (if (> (JR.i64 (- l_currentTime (JR.lexicalField this 'f_startTime))) (JR.i64 (JR.lexicalField this 'f_delay)))
            (progn
            (setf (JR.lexicalField this 'f_startTime) l_currentTime)
            (cl-return-from jreturn t)))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getElapsedTNT_0) (cl-defgeneric jm_getElapsedTNT_0 (this)))
(cl-defmethod jm_getElapsedTNT_0 ((this TimeDelayHelper))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i64 (- (JR.currentTimeMillis) (JR.lexicalField this 'f_startTime)))))))

    
(unless (fboundp 'jm_getElapsed_1) (cl-defgeneric jm_getElapsed_1 (this p1)))
(cl-defmethod jm_getElapsed_1 ((this TimeDelayHelper) l_currentTime)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i64 (- l_currentTime (JR.lexicalField this 'f_startTime)))))))

    
(unless (fboundp 'jm_isElapsed_2) (cl-defgeneric jm_isElapsed_2 (this p1 p2)))
(cl-defmethod jm_isElapsed_2 ((this TimeDelayHelper) l_currentTime l_time)
  (let ()
    (cl-block jreturn
        (if (> (jm_getElapsed_1 this l_currentTime) l_time)
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_isElapsedTNT_1) (cl-defgeneric jm_isElapsedTNT_1 (this p1)))
(cl-defmethod jm_isElapsedTNT_1 ((this TimeDelayHelper) l_time)
  (let ()
    (cl-block jreturn
        (if (> (jm_getElapsedTNT_0 this) l_time)
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_setStartTime_1) (cl-defgeneric jm_setStartTime_1 (this p1)))
(cl-defmethod jm_setStartTime_1 ((this TimeDelayHelper) l_startTime)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_startTime) l_startTime))))

    
(unless (fboundp 'jm_getStartTime_0) (cl-defgeneric jm_getStartTime_0 (this)))
(cl-defmethod jm_getStartTime_0 ((this TimeDelayHelper))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_startTime)))))

    
(unless (fboundp 'jm_setStartTimeTNT_0) (cl-defgeneric jm_setStartTimeTNT_0 (this)))
(cl-defmethod jm_setStartTimeTNT_0 ((this TimeDelayHelper))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_startTime) (JR.currentTimeMillis)))))

    
(unless (fboundp 'jm_pause_0) (cl-defgeneric jm_pause_0 (this)))
(cl-defmethod jm_pause_0 ((this TimeDelayHelper))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_elapsedTimeAtPause) (jm_getElapsedTNT_0 this))
        (setf (JR.lexicalField this 'f_startTime) (Long.jstatic_MAX_VALUE)))))

    
(unless (fboundp 'jm_resume_0) (cl-defgeneric jm_resume_0 (this)))
(cl-defmethod jm_resume_0 ((this TimeDelayHelper))
  (let ()
    (cl-block jreturn
        (if (/= (JR.lexicalField this 'f_elapsedTimeAtPause) (Long.jstatic_MIN_VALUE))
            (progn
            (setf (JR.lexicalField this 'f_startTime) (JR.i64 (+ (JR.currentTimeMillis) (JR.lexicalField this 'f_elapsedTimeAtPause))))
            (setf (JR.lexicalField this 'f_elapsedTimeAtPause) (Long.jstatic_MIN_VALUE))
            (jm_setStartTimeTNT_0 this)
            (cl-return-from jreturn t)))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toStringAt_1) (cl-defgeneric jm_toStringAt_1 (this p1)))
(cl-defmethod jm_toStringAt_1 ((this TimeDelayHelper) l_currentTime)
  (let (l_elapsed l_commonLabels l_elapsedAsString)
    (cl-block jreturn
        (setf l_elapsed (jm_getElapsed_1 this l_currentTime))
        (if (> l_elapsed 0)
            (progn
            (setf l_commonLabels (CommonLabels.jm_getInstance_0))
            (setf l_elapsedAsString (JR.str l_elapsed))
            (cl-return-from jreturn (jm_toString_0 (jm_append_1 (jm_append_1 (jm_appendlong_1 (jm_append_1 (jm_appendlong_1 (jm_append_1 (StringMaker.jnew_0) (slot-value l_commonLabels 'f_START)) (JR.lexicalField this 'f_startTime)) (slot-value l_commonLabels 'f_CURRENT)) l_currentTime) (slot-value l_commonLabels 'f_ELAPSED)) l_elapsedAsString))))
            (progn
            (cl-return-from jreturn (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this TimeDelayHelper))
  (let (l_currentTime l_elapsed l_commonLabels l_elapsedAsString)
    (cl-block jreturn
        (setf l_currentTime (JR.currentTimeMillis))
        (setf l_elapsed (jm_getElapsed_1 this l_currentTime))
        (if (> l_elapsed 0)
            (progn
            (setf l_commonLabels (CommonLabels.jm_getInstance_0))
            (setf l_elapsedAsString (JR.str l_elapsed))
            (cl-return-from jreturn (jm_toString_0 (jm_append_1 (jm_append_1 (jm_appendlong_1 (jm_append_1 (jm_appendlong_1 (jm_append_1 (StringMaker.jnew_0) (slot-value l_commonLabels 'f_START)) (JR.lexicalField this 'f_startTime)) (slot-value l_commonLabels 'f_CURRENT)) l_currentTime) (slot-value l_commonLabels 'f_ELAPSED)) l_elapsedAsString))))
            (progn
            (cl-return-from jreturn (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))))))


(JR.classPackage "TimeDelayHelper" "org.allbinary.time")

