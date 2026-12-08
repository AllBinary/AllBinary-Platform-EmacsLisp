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

(defclass DemoCanvasProgressUtil (JObject)
  ())

(defun DemoCanvasProgressUtil.jnew_0 ()
  (let ((this (make-instance 'DemoCanvasProgressUtil)))
    (DemoCanvasProgressUtil.jinit_0 this)
    this))

(defun DemoCanvasProgressUtil.jinit_0 (this)
  this)

    
(defun DemoCanvasProgressUtil.jm_showProgress_1 (l_demoCanvas)
  (let ()
    (cl-block jreturn
        (DemoCanvasProgressUtil.jm_showProgressOptionallyInTheBackground_2 l_demoCanvas nil))))

    
(defun DemoCanvasProgressUtil.jm_showProgressOptionallyInTheBackground_2 (l_demoCanvas l_background)
  (let (l_progressCanvas l_paintableArray)
    (cl-block jreturn
        (setf l_progressCanvas (ProgressCanvasFactory.jm_getInstance_0))
        (jm_startBackground_1 l_progressCanvas l_background)
        (setf l_paintableArray (JR.newArray nil 2))
        (setf (aref l_paintableArray 0) l_progressCanvas)
        (setf (aref l_paintableArray 1) (jm_getDefaultPaintableInterface_0 l_demoCanvas))
        (jm_setDefaultPaintableInterface_1 l_demoCanvas (PaintableComposite.jnew_1 l_paintableArray))
        (jm_setPaintableInterface_1 l_demoCanvas (jm_getDefaultPaintableInterface_0 l_demoCanvas)))))


(JR.classPackage "DemoCanvasProgressUtil" "org.allbinary.game.displayable.canvas")

