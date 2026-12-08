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

(defclass SelectionToolFactory (JObject)
  ())

(JR.registerInterfaces (quote SelectionToolFactory) (quote (GraphicsItemInterfaceFactoryInterface )))

(defun SelectionToolFactory.jnew_0 ()
  (let ((this (make-instance 'SelectionToolFactory)))
    (SelectionToolFactory.jinit_0 this)
    this))

(defun SelectionToolFactory.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this SelectionToolFactory) l_canvasJPanel)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (SelectionTool.jnew_1 l_canvasJPanel)))))
(JR.inheritStatics "SelectionToolFactory" "GraphicsItemInterfaceFactoryInterface")


(JR.classPackage "SelectionToolFactory" "org.allbinary.graphics.j2me.workarea.tools")

