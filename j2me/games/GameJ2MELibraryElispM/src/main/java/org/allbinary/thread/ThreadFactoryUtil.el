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
;;;; package org.allbinary.thread

(defclass ThreadFactoryUtil (JObject)
  ((f_logUtil :initform nil)))

(defvar ThreadFactoryUtil.jcell_instance :jnone)
(defun ThreadFactoryUtil.jstatic_instance ()
  (when (eq ThreadFactoryUtil.jcell_instance :jnone) (setq ThreadFactoryUtil.jcell_instance nil) (setq ThreadFactoryUtil.jcell_instance (ThreadFactoryUtil.jnew_0)))
  ThreadFactoryUtil.jcell_instance)
(defun ThreadFactoryUtil.jset_instance (value) (setq ThreadFactoryUtil.jcell_instance value))
(gv-define-simple-setter ThreadFactoryUtil.jstatic_instance ThreadFactoryUtil.jset_instance)

(defun ThreadFactoryUtil.jnew_0 ()
  (let ((this (make-instance 'ThreadFactoryUtil)))
    (ThreadFactoryUtil.jinit_0 this)
    this))

(defun ThreadFactoryUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  this)

    
(defun ThreadFactoryUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ThreadFactoryUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_getInstanceGameCanvasRunnable_1) (cl-defgeneric jm_getInstanceGameCanvasRunnable_1 (this p1)))
(cl-defmethod jm_getInstanceGameCanvasRunnable_1 ((this ThreadFactoryUtil) l_runnable)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getInstanceType_2 this l_runnable (jm_getType_0 l_runnable))))))

    
(unless (fboundp 'jm_getInstanceForRunnable_1) (cl-defgeneric jm_getInstanceForRunnable_1 (this p1)))
(cl-defmethod jm_getInstanceForRunnable_1 ((this ThreadFactoryUtil) l_runnable)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getInstanceType_2 this l_runnable (jm_getType_0 l_runnable))))))

    
(unless (fboundp 'jm_getInstanceType_2) (cl-defgeneric jm_getInstanceType_2 (this p1 p2)))
(cl-defmethod jm_getInstanceType_2 ((this ThreadFactoryUtil) l_runnable l_type)
  (let (l_commonStrings l_primaryThreadPool l_demoGameSingleThreadStartRunnable l_thread)
    (cl-block jreturn
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (if (J2MEUtil.jm_isHTML_0)
            (progn
            (if (or (= l_type (DemoCanvas.jstatic_TYPE)) (= l_type (AllBinaryGameCanvas.jstatic_TYPE)))
                (progn
                (setf l_demoGameSingleThreadStartRunnable (RunnableCanvasSingleThreadStartRunnable.jnew_1 l_runnable))
                (PreLogUtil.jm_put_3 (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "Using Pseudo Thread for DemoCanvas/AllBinaryGameCanvas under PlayN/HTML5: ") (jm_toString_1 (StringUtil.jm_getInstance_0) l_runnable))) this (slot-value l_commonStrings 'f_CONSTRUCTOR))
                (setf l_primaryThreadPool (PrimaryThreadPool.jm_getInstance_0))
                (jm_runTask_1 l_primaryThreadPool l_demoGameSingleThreadStartRunnable))
                (progn
                (PreLogUtil.jm_put_3 (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "Using Pseudo Thread for Runnable under PlayN/HTML5: ") (jm_toString_1 (StringUtil.jm_getInstance_0) l_runnable))) this (slot-value l_commonStrings 'f_CONSTRUCTOR))
                (setf l_primaryThreadPool (PrimaryThreadPool.jm_getInstance_0))
                (jm_runTask_1 l_primaryThreadPool l_runnable)))))
        (setf l_thread (Thread.jnew_2 l_runnable (jm_toString_0 l_runnable)))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_thread) this (slot-value l_commonStrings 'f_CONSTRUCTOR))
        (cl-return-from jreturn l_thread))))

    
(unless (fboundp 'jm_start_1) (cl-defgeneric jm_start_1 (this p1)))
(cl-defmethod jm_start_1 ((this ThreadFactoryUtil) l_thread)
  (let ()
    (cl-block jreturn
        (jm_start_0 l_thread))))


(JR.classPackage "ThreadFactoryUtil" "org.allbinary.thread")

