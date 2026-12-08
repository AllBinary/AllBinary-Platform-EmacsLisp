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

(defclass AndroidGameStatistics (BaseGameStatistics)
  ((f_view :initform nil)
   (f_totalOnDraws :initform 0)
   (f_ANDROID_STRING_ARRAY :initform nil)
   (f_TOTAL_ONDRAWS :initform nil)
   (f_ONDRAWS_RATE :initform nil)))

    
(defun AndroidGameStatistics.jnew_0 ()
  (let ((this (make-instance 'AndroidGameStatistics)))
    (AndroidGameStatistics.jinit_0 this)
    this))

(defun AndroidGameStatistics.jinit_0 (this)
  (JR.superInit "BaseGameStatistics" 0 this)
    (setf (slot-value this 'f_view) (BaseViewWrapper.jstatic_NULL_VIEW_WRAPPER))
    
    (setf (slot-value this 'f_ANDROID_STRING_ARRAY) (JR.newArray nil 14))
    (setf (slot-value this 'f_TOTAL_ONDRAWS) " Total onDraws: ")
    (setf (slot-value this 'f_ONDRAWS_RATE) " onDraws(/10) Sec: ")
  (let (l_stringUtil l_index)
    (cl-block jreturn
        (setf l_stringUtil (StringUtil.jm_getInstance_0))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (length (JR.lexicalField this 'f_ANDROID_STRING_ARRAY)))
                (cl-block jcontinue
            (setf (aref (JR.lexicalField this 'f_ANDROID_STRING_ARRAY) l_index) (slot-value l_stringUtil 'f_EMPTY_STRING)))
                (setf l_index (JR.i32 (+ l_index 1))))))))
  this)

    
(unless (fboundp 'jm_initView_1) (cl-defgeneric jm_initView_1 (this p1)))
(cl-defmethod jm_initView_1 ((this AndroidGameStatistics) l_view)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote BaseGameStatistics) (function jm_init_0) this)
        (setf (JR.lexicalField this 'f_view) (ViewWrapper.jnew_1 l_view))
        (setf (JR.lexicalField this 'f_totalOnDraws) 0))))

    
(unless (fboundp 'jm_process_0) (cl-defgeneric jm_process_0 (this)))
(cl-defmethod jm_process_0 ((this AndroidGameStatistics))
  (let ()
    (cl-block jreturn
        (jm_postInvalidate_0 (JR.lexicalField this 'f_view)))))

    
(unless (fboundp 'jm_nextOnDraw_0) (cl-defgeneric jm_nextOnDraw_0 (this)))
(cl-defmethod jm_nextOnDraw_0 ((this AndroidGameStatistics))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_totalOnDraws) (JR.i64 (+ (JR.lexicalField this 'f_totalOnDraws) 1))))))

    
(unless (fboundp 'jm_toStringArray_0) (cl-defgeneric jm_toStringArray_0 (this)))
(cl-defmethod jm_toStringArray_0 ((this AndroidGameStatistics))
  (let (l_stringArray l_index l_totalTime)
    (cl-block jreturn
        (setf l_stringArray (JR.superCall (quote BaseGameStatistics) (function jm_toStringArray_0) this))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (length l_stringArray))
                (cl-block jcontinue
            (setf (aref (JR.lexicalField this 'f_ANDROID_STRING_ARRAY) l_index) (aref l_stringArray l_index)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (setf l_totalTime (jm_getElapsed_1 (jm_getTimeDelayHelper_0 this) (slot-value (JR.lexicalField this 'f_gameTickTimeDelayHelper) 'f_startTime)))
        (setf l_totalTime (JR.ldiv l_totalTime 10000))
        (setf (aref (JR.lexicalField this 'f_ANDROID_STRING_ARRAY) 10) (JR.lexicalField this 'f_TOTAL_ONDRAWS))
        (setf (aref (JR.lexicalField this 'f_ANDROID_STRING_ARRAY) 11) (JR.str (JR.lexicalField this 'f_totalOnDraws)))
        (setf (aref (JR.lexicalField this 'f_ANDROID_STRING_ARRAY) 12) (JR.lexicalField this 'f_ONDRAWS_RATE))
        (setf (aref (JR.lexicalField this 'f_ANDROID_STRING_ARRAY) 13) (JR.str (JR.ldiv (JR.lexicalField this 'f_totalOnDraws) l_totalTime)))
        (cl-return-from jreturn (JR.lexicalField this 'f_ANDROID_STRING_ARRAY)))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this AndroidGameStatistics))
  (let (l_totalTime l_stringBuffer l_drawsOverTime)
    (cl-block jreturn
        (setf l_totalTime (jm_getElapsed_1 (jm_getTimeDelayHelper_0 this) (slot-value (JR.lexicalField this 'f_gameTickTimeDelayHelper) 'f_startTime)))
        (setf l_totalTime (JR.ldiv l_totalTime 1000))
        (if (> l_totalTime 0)
            (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer (JR.superCall (quote BaseGameStatistics) (function jm_toStringAt_1) this l_totalTime))
            (if (> (JR.lexicalField this 'f_totalOnDraws) 0)
                (progn
                (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_TOTAL_ONDRAWS))
                (jm_append_1 l_stringBuffer (JR.str (JR.lexicalField this 'f_totalOnDraws)))
                (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_ONDRAWS_RATE))
                (setf l_drawsOverTime (JR.str (JR.ldiv (JR.lexicalField this 'f_totalOnDraws) l_totalTime)))
                (jm_append_1 l_stringBuffer l_drawsOverTime)))
            (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))
            (progn
            (cl-return-from jreturn (JR.lexicalField this 'f_NOT)))))))
(JR.inheritStatics "AndroidGameStatistics" "BaseGameStatistics")


(JR.classPackage "AndroidGameStatistics" "org.allbinary.canvas")

