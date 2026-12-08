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
;;;; package org.allbinary.thread

(defclass ConcurrentImageLoadingProcessor (BaseImageLoadingProcessor)
  ((f_logUtil :initform nil)
   (f_runnable :initform nil)))

(defclass ConcurrentImageLoadingProcessor_ImageCacheRunnable (ABRunnable)
  ((f_imageCache :initform nil)))

        
(defun ConcurrentImageLoadingProcessor_ImageCacheRunnable.jnew_1 (l_imageCache)
  (let ((this (make-instance 'ConcurrentImageLoadingProcessor_ImageCacheRunnable)))
    (JR.rememberOuter this)
    (ConcurrentImageLoadingProcessor_ImageCacheRunnable.jinit_1 this l_imageCache)
    this))

(defun ConcurrentImageLoadingProcessor_ImageCacheRunnable.jinit_1 (this l_imageCache)
  (JR.superInit "ABRunnable" 0 this)
        
  (let ()
    (cl-block jreturn
            (setf (JR.lexicalField this 'f_imageCache) l_imageCache)))
  this)

        
(unless (fboundp 'jm_run_0) (cl-defgeneric jm_run_0 (this)))
(cl-defmethod jm_run_0 ((this ConcurrentImageLoadingProcessor_ImageCacheRunnable))
  (let (l_logUtil l_progressCanvas l_commonStrings)
    (cl-block jreturn
            (setf l_logUtil (LogUtil.jm_getInstance_0))
            (condition-case jcaught (progn
                (jm_setRunning_1 this t)
                (jm_waitForLoadNow_0 (JR.lexicalField this 'f_imageCache))
                (jm_loadImages_0 (JR.lexicalField this 'f_imageCache))
                (jm_loadRemainingAnimations_0 (JR.lexicalField this 'f_imageCache))
                (jm_setRunning_1 this nil)
                (setf l_progressCanvas (ProgressCanvasFactory.jm_getInstance_0))
                (if (not (slot-value l_progressCanvas 'f_inProgress))
                    (progn
                    (jm_endFromInitialLazyLoadingComplete_0 l_progressCanvas)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                (jm_setRunning_1 this nil)
                (setf l_commonStrings (CommonStrings.jm_getInstance_0))
                (jm_put_4 l_logUtil (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_RUN) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "ConcurrentImageLoadingProcessor_ImageCacheRunnable" "ABRunnable")


    
(defun ConcurrentImageLoadingProcessor.jnew_1 (l_imageCache)
  (let ((this (make-instance 'ConcurrentImageLoadingProcessor)))
    (ConcurrentImageLoadingProcessor.jinit_1 this l_imageCache)
    this))

(defun ConcurrentImageLoadingProcessor.jinit_1 (this l_imageCache)
  (JR.superInit "BaseImageLoadingProcessor" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_runnable) (let ((*JR.enclosingInstance* this)) (ConcurrentImageLoadingProcessor_ImageCacheRunnable.jnew_1 l_imageCache)))))
  this)

    
(unless (fboundp 'jm_runTask_0) (cl-defgeneric jm_runTask_0 (this)))
(cl-defmethod jm_runTask_0 ((this ConcurrentImageLoadingProcessor))
  (let ()
    (cl-block jreturn
        (if (not (jm_isRunning_0 (JR.lexicalField this 'f_runnable)))
            (progn
            (jm_runTask_1 (ImageThreadPool.jm_getInstance_0) (JR.lexicalField this 'f_runnable)))))))
(JR.inheritStatics "ConcurrentImageLoadingProcessor" "BaseImageLoadingProcessor")


(JR.classPackage "ConcurrentImageLoadingProcessor" "org.allbinary.thread")

