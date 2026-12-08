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

(defclass ProfilingRefreshHelper (AndroidGameStatistics)
  ((f_firstTime :initform nil)
   (f_bestFrameProcessingTime :initform 0)
   (f_worstFrameProcessingTime :initform 0)
   (f_frameProcessingTimeElapsed :initform 0)))

(defvar ProfilingRefreshHelper.jcell_instance :jnone)
(defun ProfilingRefreshHelper.jstatic_instance ()
  (when (eq ProfilingRefreshHelper.jcell_instance :jnone) (setq ProfilingRefreshHelper.jcell_instance nil) (setq ProfilingRefreshHelper.jcell_instance (ProfilingRefreshHelper.jnew_0)))
  ProfilingRefreshHelper.jcell_instance)
(defun ProfilingRefreshHelper.jset_instance (value) (setq ProfilingRefreshHelper.jcell_instance value))
(gv-define-simple-setter ProfilingRefreshHelper.jstatic_instance ProfilingRefreshHelper.jset_instance)

    
(defun ProfilingRefreshHelper.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ProfilingRefreshHelper.jstatic_instance)))))

    
(defun ProfilingRefreshHelper.jnew_0 ()
  (let ((this (make-instance 'ProfilingRefreshHelper)))
    (ProfilingRefreshHelper.jinit_0 this)
    this))

(defun ProfilingRefreshHelper.jinit_0 (this)
  (JR.superInit "AndroidGameStatistics" 0 this)
    (setf (slot-value this 'f_firstTime) t)
    
    
    
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_initView_1) (cl-defgeneric jm_initView_1 (this p1)))
(cl-defmethod jm_initView_1 ((this ProfilingRefreshHelper) l_view)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote AndroidGameStatistics) (function jm_initView_1) this l_view)
        (setf (JR.lexicalField this 'f_frameProcessingTimeElapsed) (jm_getStartTime_0 (jm_getTimeDelayHelper_0 this)))
        (setf (JR.lexicalField this 'f_bestFrameProcessingTime) (Integer.jstatic_MAX_VALUE))
        (setf (JR.lexicalField this 'f_worstFrameProcessingTime) 0))))

    
(unless (fboundp 'jm_nextFrame_0) (cl-defgeneric jm_nextFrame_0 (this)))
(cl-defmethod jm_nextFrame_0 ((this ProfilingRefreshHelper))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_frameProcessingTimeElapsed) (JR.i64 (- (JR.currentTimeMillis) (JR.lexicalField this 'f_frameProcessingTimeElapsed))))
        (if (not (eq (JR.lexicalField this 'f_firstTime) t))
            (progn
            (if (> (JR.lexicalField this 'f_frameProcessingTimeElapsed) (JR.i64 (JR.lexicalField this 'f_worstFrameProcessingTime)))
                (progn
                (setf (JR.lexicalField this 'f_worstFrameProcessingTime) (JR.i32 (JR.lexicalField this 'f_frameProcessingTimeElapsed)))))
            (if (< (JR.lexicalField this 'f_frameProcessingTimeElapsed) (JR.i64 (JR.lexicalField this 'f_bestFrameProcessingTime)))
                (progn
                (setf (JR.lexicalField this 'f_bestFrameProcessingTime) (JR.i32 (JR.lexicalField this 'f_frameProcessingTimeElapsed))))))
            (progn
            (setf (JR.lexicalField this 'f_firstTime) nil)))
        (JR.superCall (quote AndroidGameStatistics) (function jm_nextFrame_0) this))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this ProfilingRefreshHelper))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (JR.superCall (quote AndroidGameStatistics) (function jm_toString_0) this)) " Worst: ") (JR.lexicalField this 'f_worstFrameProcessingTime)) " Best: ") (JR.lexicalField this 'f_bestFrameProcessingTime)))))))
(JR.inheritStatics "ProfilingRefreshHelper" "AndroidGameStatistics")


(JR.classPackage "ProfilingRefreshHelper" "org.allbinary.canvas")

