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
;;;; package org.allbinary.canvas

(defclass BaseGameStatistics (JObject)
  ((f_timeDelayHelper :initform nil)
   (f_updateDelayHelper :initform nil)
   (f_totalRefreshes :initform 0)
   (f_totalFrames :initform 0)
   (f_gameTickTimeDelayHelper :initform nil)
   (f_DEFAULT_SCALE_FACTOR :initform 0)
   (f_NOT :initform nil)
   (f_EMPTY_STRING :initform nil)
   (f_STRING_ARRAY :initform nil)
   (f_SPACE_CHAR :initform 0)
   (f_PLUS_CHAR :initform 0)
   (f_X_CHAR :initform 0)
   (f_CHAR_ARRAY :initform nil)
   (f_primitiveLongSingleton :initform nil)))

    
(defun BaseGameStatistics.jnew_0 ()
  (let ((this (make-instance 'BaseGameStatistics)))
    (BaseGameStatistics.jinit_0 this)
    this))

(defun BaseGameStatistics.jinit_0 (this)
    (setf (slot-value this 'f_timeDelayHelper) (TimeDelayHelper.jnew_1 (Integer.jstatic_MAX_VALUE)))
    (setf (slot-value this 'f_updateDelayHelper) (TimeDelayHelper.jnew_1 2000))
    
    
    (setf (slot-value this 'f_gameTickTimeDelayHelper) (GameTickTimeDelayHelperFactory.jm_getInstance_0))
    (setf (slot-value this 'f_DEFAULT_SCALE_FACTOR) (slot-value (ScaleFactorFactory.jm_getInstance_0) 'f_DEFAULT_SCALE_FACTOR))
    (setf (slot-value this 'f_NOT) "Not enough Time to Calculate")
    (setf (slot-value this 'f_EMPTY_STRING) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_STRING_ARRAY) (vector " Total Time: " (JR.lexicalField this 'f_EMPTY_STRING) " Total Frames: " (JR.lexicalField this 'f_EMPTY_STRING) " Frames/10 Sec: " (JR.lexicalField this 'f_EMPTY_STRING) " Total Paints: " (JR.lexicalField this 'f_EMPTY_STRING) " Paints/10 Sec: " (JR.lexicalField this 'f_EMPTY_STRING)))
    (setf (slot-value this 'f_SPACE_CHAR) 32)
    (setf (slot-value this 'f_PLUS_CHAR) ?\+)
    (setf (slot-value this 'f_X_CHAR) ?X)
    (setf (slot-value this 'f_CHAR_ARRAY) (vector (vector ?F ?r ?a ?m ?e ?s ?\/ ?1 ?0 32 ?S ?e ?c ?\:) (vector ?X ?X) (vector ?P ?a ?i ?n ?t ?s ?\/ ?1 ?0 32 ?S ?e ?c ?\:) (vector ?X ?X)))
    (setf (slot-value this 'f_primitiveLongSingleton) (PrimitiveLongSingleton.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this BaseGameStatistics))
  (let ()
    (cl-block jreturn
        (jm_setStartTimeTNT_0 (JR.lexicalField this 'f_timeDelayHelper))
        (setf (JR.lexicalField this 'f_totalRefreshes) 0)
        (setf (JR.lexicalField this 'f_totalFrames) 0))))

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this BaseGameStatistics) l_string)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_process_0) (cl-defgeneric jm_process_0 (this)))
(cl-defmethod jm_process_0 ((this BaseGameStatistics))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_nextFrame_0) (cl-defgeneric jm_nextFrame_0 (this)))
(cl-defmethod jm_nextFrame_0 ((this BaseGameStatistics))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_totalFrames) (JR.i64 (+ (JR.lexicalField this 'f_totalFrames) 1))))))

    
(unless (fboundp 'jm_nextRefresh_0) (cl-defgeneric jm_nextRefresh_0 (this)))
(cl-defmethod jm_nextRefresh_0 ((this BaseGameStatistics))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_totalRefreshes) (JR.i64 (+ (JR.lexicalField this 'f_totalRefreshes) 1))))))

    
(unless (fboundp 'jm_getRefreshRate_0) (cl-defgeneric jm_getRefreshRate_0 (this)))
(cl-defmethod jm_getRefreshRate_0 ((this BaseGameStatistics))
  (let (l_elapsed l_time)
    (cl-block jreturn
        (setf l_elapsed (jm_getElapsed_1 (JR.lexicalField this 'f_timeDelayHelper) (slot-value (JR.lexicalField this 'f_gameTickTimeDelayHelper) 'f_startTime)))
        (if (> l_elapsed 1)
            (progn
            (setf l_time (JR.i16 (JR.i32 (JR.ldiv (JR.lexicalField this 'f_totalRefreshes) (ash l_elapsed (- (logand (JR.lexicalField this 'f_DEFAULT_SCALE_FACTOR) 63)))))))
            (cl-return-from jreturn l_time))
            (progn
            (cl-return-from jreturn 0))))))

    
(unless (fboundp 'jm_getTimeDelayHelper_0) (cl-defgeneric jm_getTimeDelayHelper_0 (this)))
(cl-defmethod jm_getTimeDelayHelper_0 ((this BaseGameStatistics))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_timeDelayHelper)))))

    
(unless (fboundp 'jm_to2DCharArray_0) (cl-defgeneric jm_to2DCharArray_0 (this)))
(cl-defmethod jm_to2DCharArray_0 ((this BaseGameStatistics))
  (let (l_totalTime l_framesPerSec l_tens l_removeTens l_refreshesPerSec)
    (cl-block jreturn
        (setf l_totalTime (jm_getElapsed_1 (JR.lexicalField this 'f_timeDelayHelper) (slot-value (JR.lexicalField this 'f_gameTickTimeDelayHelper) 'f_startTime)))
        (setf l_totalTime (ash l_totalTime (- (logand (JR.lexicalField this 'f_DEFAULT_SCALE_FACTOR) 63))))
        (if (and (> l_totalTime 0) (jm_isTime_1 (JR.lexicalField this 'f_updateDelayHelper) (slot-value (JR.lexicalField this 'f_gameTickTimeDelayHelper) 'f_startTime)))
            (progn
            (setf l_framesPerSec (JR.i32 (JR.ldiv (JR.lexicalField this 'f_totalFrames) l_totalTime)))
            (if (< l_framesPerSec 10)
                (progn
                (setf (aref (aref (JR.lexicalField this 'f_CHAR_ARRAY) 1) 0) (JR.lexicalField this 'f_SPACE_CHAR))
                (setf (aref (aref (JR.lexicalField this 'f_CHAR_ARRAY) 1) 1) (aref (slot-value (JR.lexicalField this 'f_primitiveLongSingleton) 'f_NUMBER_CHAR_ARRAY) l_framesPerSec)))
                (if (< l_framesPerSec 100)
                (progn
                (setf l_tens (JR.idiv l_framesPerSec 10))
                (setf l_removeTens (JR.i32 (* l_tens 10)))
                (setf (aref (aref (JR.lexicalField this 'f_CHAR_ARRAY) 1) 0) (aref (slot-value (JR.lexicalField this 'f_primitiveLongSingleton) 'f_NUMBER_CHAR_ARRAY) l_tens))
                (setf (aref (aref (JR.lexicalField this 'f_CHAR_ARRAY) 1) 1) (aref (slot-value (JR.lexicalField this 'f_primitiveLongSingleton) 'f_NUMBER_CHAR_ARRAY) (JR.i32 (- l_framesPerSec l_removeTens)))))
                (progn
                (setf (aref (aref (JR.lexicalField this 'f_CHAR_ARRAY) 1) 0) (JR.lexicalField this 'f_PLUS_CHAR))
                (setf (aref (aref (JR.lexicalField this 'f_CHAR_ARRAY) 1) 1) (JR.lexicalField this 'f_PLUS_CHAR)))))
            (setf l_refreshesPerSec (JR.i32 (JR.ldiv (JR.lexicalField this 'f_totalRefreshes) l_totalTime)))
            (if (< l_refreshesPerSec 10)
                (progn
                (setf (aref (aref (JR.lexicalField this 'f_CHAR_ARRAY) 3) 0) (JR.lexicalField this 'f_X_CHAR))
                (setf (aref (aref (JR.lexicalField this 'f_CHAR_ARRAY) 3) 1) (aref (slot-value (JR.lexicalField this 'f_primitiveLongSingleton) 'f_NUMBER_CHAR_ARRAY) l_refreshesPerSec)))
                (if (< l_refreshesPerSec 100)
                (progn
                (setf l_tens (JR.idiv l_refreshesPerSec 10))
                (setf l_removeTens (JR.i32 (* l_tens 10)))
                (setf (aref (aref (JR.lexicalField this 'f_CHAR_ARRAY) 3) 0) (aref (slot-value (JR.lexicalField this 'f_primitiveLongSingleton) 'f_NUMBER_CHAR_ARRAY) (JR.idiv l_refreshesPerSec 10)))
                (setf (aref (aref (JR.lexicalField this 'f_CHAR_ARRAY) 3) 1) (aref (slot-value (JR.lexicalField this 'f_primitiveLongSingleton) 'f_NUMBER_CHAR_ARRAY) (JR.i32 (- l_refreshesPerSec l_removeTens)))))
                (progn
                (setf (aref (aref (JR.lexicalField this 'f_CHAR_ARRAY) 3) 0) (JR.lexicalField this 'f_PLUS_CHAR))
                (setf (aref (aref (JR.lexicalField this 'f_CHAR_ARRAY) 3) 1) (JR.lexicalField this 'f_PLUS_CHAR)))))))
        (cl-return-from jreturn (JR.lexicalField this 'f_CHAR_ARRAY)))))

    
(unless (fboundp 'jm_toStringArray_0) (cl-defgeneric jm_toStringArray_0 (this)))
(cl-defmethod jm_toStringArray_0 ((this BaseGameStatistics))
  (let (l_totalTime l_string)
    (cl-block jreturn
        (setf l_totalTime (jm_getElapsed_1 (JR.lexicalField this 'f_timeDelayHelper) (slot-value (JR.lexicalField this 'f_gameTickTimeDelayHelper) 'f_startTime)))
        (setf l_totalTime (JR.ldiv l_totalTime 10000))
        (if (> l_totalTime 0)
            (progn
            (setf (aref (JR.lexicalField this 'f_STRING_ARRAY) 1) (JR.str l_totalTime))
            (setf (aref (JR.lexicalField this 'f_STRING_ARRAY) 3) (JR.str (JR.lexicalField this 'f_totalFrames)))
            (setf (aref (JR.lexicalField this 'f_STRING_ARRAY) 5) (JR.str (JR.ldiv (JR.lexicalField this 'f_totalFrames) l_totalTime)))
            (setf (aref (JR.lexicalField this 'f_STRING_ARRAY) 7) (JR.str (JR.lexicalField this 'f_totalRefreshes)))
            (setf (aref (JR.lexicalField this 'f_STRING_ARRAY) 9) (JR.str (JR.ldiv (JR.lexicalField this 'f_totalRefreshes) l_totalTime))))
            (progn
            (setf l_string (JR.lexicalField this 'f_EMPTY_STRING))
            (setf (aref (JR.lexicalField this 'f_STRING_ARRAY) 1) l_string)
            (setf (aref (JR.lexicalField this 'f_STRING_ARRAY) 3) l_string)
            (setf (aref (JR.lexicalField this 'f_STRING_ARRAY) 5) l_string)
            (setf (aref (JR.lexicalField this 'f_STRING_ARRAY) 7) l_string)
            (setf (aref (JR.lexicalField this 'f_STRING_ARRAY) 9) l_string)))
        (cl-return-from jreturn (JR.lexicalField this 'f_STRING_ARRAY)))))

    
(unless (fboundp 'jm_toStringAt_1) (cl-defgeneric jm_toStringAt_1 (this p1)))
(cl-defmethod jm_toStringAt_1 ((this BaseGameStatistics) l_totalTime)
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (aref (JR.lexicalField this 'f_STRING_ARRAY) 0))
        (jm_appendlong_1 l_stringBuffer l_totalTime)
        (jm_append_1 l_stringBuffer (aref (JR.lexicalField this 'f_STRING_ARRAY) 2))
        (jm_appendlong_1 l_stringBuffer (JR.lexicalField this 'f_totalFrames))
        (jm_append_1 l_stringBuffer (aref (JR.lexicalField this 'f_STRING_ARRAY) 4))
        (jm_appendlong_1 l_stringBuffer (JR.ldiv (JR.lexicalField this 'f_totalFrames) l_totalTime))
        (if (> (JR.lexicalField this 'f_totalRefreshes) 0)
            (progn
            (jm_append_1 l_stringBuffer (aref (JR.lexicalField this 'f_STRING_ARRAY) 6))
            (jm_appendlong_1 l_stringBuffer (JR.lexicalField this 'f_totalRefreshes))
            (jm_append_1 l_stringBuffer (aref (JR.lexicalField this 'f_STRING_ARRAY) 8))
            (jm_appendlong_1 l_stringBuffer (JR.ldiv (JR.lexicalField this 'f_totalRefreshes) l_totalTime))
            (jm_append_1 l_stringBuffer (slot-value (CommonSeps.jm_getInstance_0) 'f_NEW_LINE))))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this BaseGameStatistics))
  (let (l_totalTime)
    (cl-block jreturn
        (setf l_totalTime (jm_getElapsed_1 (JR.lexicalField this 'f_timeDelayHelper) (slot-value (JR.lexicalField this 'f_gameTickTimeDelayHelper) 'f_startTime)))
        (setf l_totalTime (JR.ldiv l_totalTime 1000))
        (if (> l_totalTime 0)
            (progn
            (cl-return-from jreturn (jm_toStringAt_1 this l_totalTime)))
            (progn
            (cl-return-from jreturn (JR.lexicalField this 'f_NOT)))))))


(JR.classPackage "BaseGameStatistics" "org.allbinary.canvas")

