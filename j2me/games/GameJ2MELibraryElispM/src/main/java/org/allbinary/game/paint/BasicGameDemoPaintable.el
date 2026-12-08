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

(defclass BasicGameDemoPaintable (StatePaintable)
  ((f_mainDemoStatePaintable :initform nil)
   (f_ownershipPaintable :initform nil)
   (f_helpPaintableInterface :initform nil)
   (f_currentStatePaintable :initform nil)))

    
(defun BasicGameDemoPaintable.jnew_3 (l_mainDemoStatePaintable l_ownershipPaintable l_helpPaintableInterface)
  (let ((this (make-instance 'BasicGameDemoPaintable)))
    (BasicGameDemoPaintable.jinit_3 this l_mainDemoStatePaintable l_ownershipPaintable l_helpPaintableInterface)
    this))

(defun BasicGameDemoPaintable.jinit_3 (this l_mainDemoStatePaintable l_ownershipPaintable l_helpPaintableInterface)
  (JR.superInit "StatePaintable" 0 this)
    
    
    
    (setf (slot-value this 'f_currentStatePaintable) (NullPaintable.jm_getInstance_0))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_mainDemoStatePaintable) l_mainDemoStatePaintable)
        (jm_setCurrentStatePaintable_1 this (NullPaintable.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_ownershipPaintable) l_ownershipPaintable)
        (setf (JR.lexicalField this 'f_helpPaintableInterface) l_helpPaintableInterface)))
  this)

    
(unless (fboundp 'jm_setState_1) (cl-defgeneric jm_setState_1 (this p1)))
(cl-defmethod jm_setState_1 ((this BasicGameDemoPaintable) l_state)
  (let ()
    (cl-block jreturn
        (if (= l_state 0)
            (progn
            (jm_setCurrentStatePaintable_1 this (jm_getMainDemoStatePaintable_0 this)))
            (if (= l_state 1)
            (progn
            (jm_setCurrentStatePaintable_1 this (JR.lexicalField this 'f_helpPaintableInterface)))
            (progn
            (jm_setCurrentStatePaintable_1 this (JR.lexicalField this 'f_ownershipPaintable))))))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this BasicGameDemoPaintable) l_graphics)
  (let ()
    (cl-block jreturn
        (jm_paint_1 (jm_getCurrentStatePaintable_0 this) l_graphics))))

    
(unless (fboundp 'jm_getHelpPaintableInterface_0) (cl-defgeneric jm_getHelpPaintableInterface_0 (this)))
(cl-defmethod jm_getHelpPaintableInterface_0 ((this BasicGameDemoPaintable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_helpPaintableInterface)))))

    
(unless (fboundp 'jm_setCurrentStatePaintable_1) (cl-defgeneric jm_setCurrentStatePaintable_1 (this p1)))
(cl-defmethod jm_setCurrentStatePaintable_1 ((this BasicGameDemoPaintable) l_currentStatePaintable)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_currentStatePaintable) l_currentStatePaintable))))

    
(unless (fboundp 'jm_getCurrentStatePaintable_0) (cl-defgeneric jm_getCurrentStatePaintable_0 (this)))
(cl-defmethod jm_getCurrentStatePaintable_0 ((this BasicGameDemoPaintable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_currentStatePaintable)))))

    
(unless (fboundp 'jm_getMainDemoStatePaintable_0) (cl-defgeneric jm_getMainDemoStatePaintable_0 (this)))
(cl-defmethod jm_getMainDemoStatePaintable_0 ((this BasicGameDemoPaintable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_mainDemoStatePaintable)))))
(JR.inheritStatics "BasicGameDemoPaintable" "StatePaintable")


(JR.classPackage "BasicGameDemoPaintable" "org.allbinary.game.paint")

