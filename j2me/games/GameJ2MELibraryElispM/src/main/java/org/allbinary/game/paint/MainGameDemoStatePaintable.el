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
;;;; package org.allbinary.game.paint

(defclass MainGameDemoStatePaintable (Paintable)
  ((f_ownershipPaintableInterface :initform nil)
   (f_menuPaintableInterface :initform nil)))

    
(defun MainGameDemoStatePaintable.jnew_2 (l_ownershipPaintableInterface l_menuPaintableInterface)
  (let ((this (make-instance 'MainGameDemoStatePaintable)))
    (MainGameDemoStatePaintable.jinit_2 this l_ownershipPaintableInterface l_menuPaintableInterface)
    this))

(defun MainGameDemoStatePaintable.jinit_2 (this l_ownershipPaintableInterface l_menuPaintableInterface)
  (JR.superInit "Paintable" 0 this)
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_ownershipPaintableInterface) l_ownershipPaintableInterface)
        (setf (JR.lexicalField this 'f_menuPaintableInterface) l_menuPaintableInterface)))
  this)

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this MainGameDemoStatePaintable) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_paint_1 (JR.lexicalField this 'f_menuPaintableInterface) l_graphics)
        (jm_paint_1 (JR.lexicalField this 'f_ownershipPaintableInterface) l_graphics)))))

    
(unless (fboundp 'jm_getOwnershipPaintableInterface_0) (cl-defgeneric jm_getOwnershipPaintableInterface_0 (this)))
(cl-defmethod jm_getOwnershipPaintableInterface_0 ((this MainGameDemoStatePaintable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_ownershipPaintableInterface)))))

    
(unless (fboundp 'jm_getMenuPaintableInterface_0) (cl-defgeneric jm_getMenuPaintableInterface_0 (this)))
(cl-defmethod jm_getMenuPaintableInterface_0 ((this MainGameDemoStatePaintable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_menuPaintableInterface)))))
(JR.inheritStatics "MainGameDemoStatePaintable" "Paintable")


(JR.classPackage "MainGameDemoStatePaintable" "org.allbinary.game.paint")

