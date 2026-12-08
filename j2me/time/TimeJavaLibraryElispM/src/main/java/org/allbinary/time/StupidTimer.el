;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.time

(defclass StupidTimer (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_nullUtil :initform nil)
   (f_threadObjectUtil :initform nil)))

(defun StupidTimer.jnew_0 ()
  (let ((this (make-instance 'StupidTimer)))
    (StupidTimer.jinit_0 this)
    this))

(defun StupidTimer.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
    (setf (slot-value this 'f_threadObjectUtil) (ThreadObjectUtil.jm_getInstance_0))
  this)

    
(unless (fboundp 'jm_visitBool_1) (cl-defgeneric jm_visitBool_1 (this p1)))
(cl-defmethod jm_visitBool_1 ((this StupidTimer) l_visitorInterface)
  (let (l_result l_result2)
    (cl-block jreturn
        (setf l_result (jm_visit_1 l_visitorInterface (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT)))
        (setf l_result2 (jm_booleanValue_0 l_result))
        (cl-return-from jreturn l_result2))))

    
(unless (fboundp 'jm_visit_2) (cl-defgeneric jm_visit_2 (this p1 p2)))
(cl-defmethod jm_visit_2 ((this StupidTimer) l_visitorInterface l_timeDelayHelper)
  (let (l_tookTooLong l_WAITING_FOR l_index)
    (cl-block jreturn
        (setf l_tookTooLong nil)
        (setf l_WAITING_FOR "Waiting for: ")
        (PreLogUtil.jm_put_3 (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) l_WAITING_FOR) (jm_toString_1 (StringUtil.jm_getInstance_0) l_visitorInterface))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_VISIT))
        (setf l_index 0)
        (cl-block jbreak (while (jm_visitBool_1 this l_visitorInterface)
                (cl-block jcontinue
            (if (= (JR.rem l_index 10) 0)
                (progn
                (PreLogUtil.jm_put_3 (jm_toString_0 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) l_WAITING_FOR) l_index)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_VISIT))))
            (setf l_index (JR.i32 (+ l_index 1)))
            (JR.withMonitor (this)
                (jm_waitObjectFor_2 (JR.lexicalField this 'f_threadObjectUtil) this 1800))
            (if (jm_isTimeTNT_0 l_timeDelayHelper)
                (progn
                (setf l_tookTooLong t)
                (cl-return-from jbreak))))))
        (if l_tookTooLong
            (progn
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_VISIT) (JR.newException "Exception" (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "Took Too Long: ") (jm_toString_1 (StringUtil.jm_getInstance_0) l_visitorInterface))))))
            (progn
            (PreLogUtil.jm_put_3 (jm_toString_0 l_timeDelayHelper) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_VISIT)))))))

    
(unless (fboundp 'jm_stopWaiting_0) (cl-defgeneric jm_stopWaiting_0 (this)))
(cl-defmethod jm_stopWaiting_0 ((this StupidTimer))
  (let ()
    (cl-block jreturn
        (JR.withMonitor (this)
            (jm_notifyObject_1 (JR.lexicalField this 'f_threadObjectUtil) this)))))


(JR.classPackage "StupidTimer" "org.allbinary.time")

