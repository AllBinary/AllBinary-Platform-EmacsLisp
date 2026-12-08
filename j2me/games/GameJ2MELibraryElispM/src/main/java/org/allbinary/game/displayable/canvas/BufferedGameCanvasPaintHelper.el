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

(defclass BufferedGameCanvasPaintHelper (ProcessPaintable)
  ((f_gameCanvas :initform nil)
   (f_offScreenImage :initform nil)
   (f_previousImage :initform nil)
   (f_circularIndexUtil :initform nil)
   (f_drawCircularIndexUtil :initform nil)
   (f_anchor :initform 0)))

(defvar BufferedGameCanvasPaintHelper.jcell_MAX_IMAGES :jnone)
(defun BufferedGameCanvasPaintHelper.jstatic_MAX_IMAGES ()
  (when (eq BufferedGameCanvasPaintHelper.jcell_MAX_IMAGES :jnone) (setq BufferedGameCanvasPaintHelper.jcell_MAX_IMAGES 0) (setq BufferedGameCanvasPaintHelper.jcell_MAX_IMAGES 4))
  BufferedGameCanvasPaintHelper.jcell_MAX_IMAGES)
(defun BufferedGameCanvasPaintHelper.jset_MAX_IMAGES (value) (setq BufferedGameCanvasPaintHelper.jcell_MAX_IMAGES value))
(gv-define-simple-setter BufferedGameCanvasPaintHelper.jstatic_MAX_IMAGES BufferedGameCanvasPaintHelper.jset_MAX_IMAGES)

    
(defun BufferedGameCanvasPaintHelper.jnew_1 (l_gameCanvas)
  (let ((this (make-instance 'BufferedGameCanvasPaintHelper)))
    (BufferedGameCanvasPaintHelper.jinit_1 this l_gameCanvas)
    this))

(defun BufferedGameCanvasPaintHelper.jinit_1 (this l_gameCanvas)
  (JR.superInit "ProcessPaintable" 0 this)
    (setf (slot-value this 'f_gameCanvas) (NullCanvas.jstatic_NULL_CANVAS))
    (setf (slot-value this 'f_offScreenImage) (JR.newArray nil (BufferedGameCanvasPaintHelper.jstatic_MAX_IMAGES)))
    (setf (slot-value this 'f_previousImage) (NullImage.jstatic_NULL_IMAGE))
    (setf (slot-value this 'f_circularIndexUtil) (CircularIndexUtil.jm_createInstance_1 (BufferedGameCanvasPaintHelper.jstatic_MAX_IMAGES)))
    (setf (slot-value this 'f_drawCircularIndexUtil) (CircularIndexUtil.jm_createInstanceAt_2 (JR.i32 (- (BufferedGameCanvasPaintHelper.jstatic_MAX_IMAGES) 1)) (BufferedGameCanvasPaintHelper.jstatic_MAX_IMAGES)))
    (setf (slot-value this 'f_anchor) (Anchor.jstatic_TOP_LEFT))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "Exception" "No Longer Used"))))
  this)

    
(unless (fboundp 'jm_process_0) (cl-defgeneric jm_process_0 (this)))
(cl-defmethod jm_process_0 ((this BufferedGameCanvasPaintHelper))
  (let (l_myCanvas)
    (cl-block jreturn
        (setf l_myCanvas (JR.lexicalField this 'f_gameCanvas))
        (jm_draw_1 l_myCanvas (jm_getGraphics_0 (aref (JR.lexicalField this 'f_offScreenImage) (jm_getIndex_0 (JR.lexicalField this 'f_circularIndexUtil)))))
        (jm_next_0 (JR.lexicalField this 'f_circularIndexUtil))
        (jm_next_0 (JR.lexicalField this 'f_drawCircularIndexUtil)))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this BufferedGameCanvasPaintHelper) l_graphics)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_previousImage) (aref (JR.lexicalField this 'f_offScreenImage) (jm_getIndex_0 (JR.lexicalField this 'f_drawCircularIndexUtil))))
        (jm_drawImage_4 l_graphics (JR.lexicalField this 'f_previousImage) 0 0 (JR.lexicalField this 'f_anchor)))))
(JR.inheritStatics "BufferedGameCanvasPaintHelper" "ProcessPaintable")


(JR.classPackage "BufferedGameCanvasPaintHelper" "org.allbinary.game.displayable.canvas")

