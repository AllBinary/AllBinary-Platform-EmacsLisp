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
;;;; package org.allbinary.graphics.j2me.workarea.tools

(defclass LinesGraphicItemFactory (JObject)
  ())

(JR.registerInterfaces (quote LinesGraphicItemFactory) (quote (GraphicsItemInterfaceFactoryInterface )))

(defun LinesGraphicItemFactory.jnew_0 ()
  (let ((this (make-instance 'LinesGraphicItemFactory)))
    (LinesGraphicItemFactory.jinit_0 this)
    this))

(defun LinesGraphicItemFactory.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this LinesGraphicItemFactory) l_canvasJPanel)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (LinesGraphicItem.jnew_0)))))
(JR.inheritStatics "LinesGraphicItemFactory" "GraphicsItemInterfaceFactoryInterface")


(JR.classPackage "LinesGraphicItemFactory" "org.allbinary.graphics.j2me.workarea.tools")

