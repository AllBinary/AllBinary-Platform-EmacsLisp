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
;;;; package org.allbinary.game.displayable.canvas

(defclass GameCanvasPaintHelper (ProcessPaintable)
  ((f_gameCanvas :initform nil)))

    
(defun GameCanvasPaintHelper.jnew_1 (l_gameCanvas)
  (let ((this (make-instance 'GameCanvasPaintHelper)))
    (GameCanvasPaintHelper.jinit_1 this l_gameCanvas)
    this))

(defun GameCanvasPaintHelper.jinit_1 (this l_gameCanvas)
  (JR.superInit "ProcessPaintable" 0 this)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_gameCanvas) l_gameCanvas)))
  this)

    
(unless (fboundp 'jm_process_0) (cl-defgeneric jm_process_0 (this)))
(cl-defmethod jm_process_0 ((this GameCanvasPaintHelper))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this GameCanvasPaintHelper) l_graphics)
  (let ()
    (cl-block jreturn
        (jm_draw_1 (JR.lexicalField this 'f_gameCanvas) l_graphics))))
(JR.inheritStatics "GameCanvasPaintHelper" "ProcessPaintable")


(JR.classPackage "GameCanvasPaintHelper" "org.allbinary.game.displayable.canvas")

