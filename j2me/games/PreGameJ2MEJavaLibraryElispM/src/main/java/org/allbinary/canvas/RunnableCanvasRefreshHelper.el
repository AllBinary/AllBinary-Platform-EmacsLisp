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

(defclass RunnableCanvasRefreshHelper (Processor)
  ((f_runnableCanvas :initform nil)))

    
(defun RunnableCanvasRefreshHelper.jnew_1 (l_runnableCanvas)
  (let ((this (make-instance 'RunnableCanvasRefreshHelper)))
    (RunnableCanvasRefreshHelper.jinit_1 this l_runnableCanvas)
    this))

(defun RunnableCanvasRefreshHelper.jinit_1 (this l_runnableCanvas)
  (JR.superInit "Processor" 0 this)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_runnableCanvas) l_runnableCanvas)))
  this)

    
(unless (fboundp 'jm_process_0) (cl-defgeneric jm_process_0 (this)))
(cl-defmethod jm_process_0 ((this RunnableCanvasRefreshHelper))
  (let ()
    (cl-block jreturn
        (jm_repaint_0 (JR.lexicalField this 'f_runnableCanvas)))))
(JR.inheritStatics "RunnableCanvasRefreshHelper" "Processor")


(JR.classPackage "RunnableCanvasRefreshHelper" "org.allbinary.canvas")

