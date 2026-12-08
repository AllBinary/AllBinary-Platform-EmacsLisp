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

(defclass GameScrollMenuPaintable (BasicGameDemoPaintable)
  ())

(JR.registerInterfaces (quote GameScrollMenuPaintable) (quote (ColorChangeListener )))

    
(defun GameScrollMenuPaintable.jnew_4 (l_mainDemoStatePaintable l_ownershipPaintable l_helpPaintableInterface l_basicColor)
  (let ((this (make-instance 'GameScrollMenuPaintable)))
    (GameScrollMenuPaintable.jinit_4 this l_mainDemoStatePaintable l_ownershipPaintable l_helpPaintableInterface l_basicColor)
    this))

(defun GameScrollMenuPaintable.jinit_4 (this l_mainDemoStatePaintable l_ownershipPaintable l_helpPaintableInterface l_basicColor)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BasicGameDemoPaintable" 3 this l_mainDemoStatePaintable l_ownershipPaintable l_helpPaintableInterface) nil)
        (jm_setColor_1 this l_basicColor)
        (jm_addListenerInterface_1 (ColorChangeEventHandler.jm_getInstance_0) this)))
  this)

    
(unless (fboundp 'jm_setState_1) (cl-defgeneric jm_setState_1 (this p1)))
(cl-defmethod jm_setState_1 ((this GameScrollMenuPaintable) l_state)
  (let ()
    (cl-block jreturn
        (jm_setCurrentStatePaintable_1 this (jm_getMainDemoStatePaintable_0 this)))))

    
(unless (fboundp 'jm_onEvent_1) (cl-defgeneric jm_onEvent_1 (this p1)))
(cl-defmethod jm_onEvent_1 ((this GameScrollMenuPaintable) l_eventObject)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_setColor_1) (cl-defgeneric jm_setColor_1 (this p1)))
(cl-defmethod jm_setColor_1 ((this GameScrollMenuPaintable) l_basicColor)
  (let (l_mainGameDemoStatePaintable l_formPaintable l_scrollSelectionForm l_item l_stringComponent l_index)
    (cl-block jreturn
        (setf l_mainGameDemoStatePaintable (jm_getMainDemoStatePaintable_0 this))
        (setf l_formPaintable (jm_getMenuPaintableInterface_0 l_mainGameDemoStatePaintable))
        (setf l_scrollSelectionForm (jm_getForm_0 l_formPaintable))
        (jm_setBasicColorP_1 (jm_getOwnershipPaintableInterface_0 l_mainGameDemoStatePaintable) l_basicColor)
        (jm_setButtonBasicColor_1 l_scrollSelectionForm l_basicColor)
        (setf l_item nil)
        (setf l_stringComponent nil)
        (progn
            (setf l_index (JR.i32 (- (jm_size_0 l_scrollSelectionForm) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (setf l_item (jm_get_1 l_scrollSelectionForm l_index))
            (setf l_stringComponent (jm_getLabelStringComponent_0 l_item))
            (if (not (null l_stringComponent))
                (progn
                (jm_setForegroundBasicColor_1 l_stringComponent l_basicColor))))
                (setf l_index (JR.i32 (- l_index 1)))))))))
(JR.inheritStatics "GameScrollMenuPaintable" "BasicGameDemoPaintable")
(JR.inheritStatics "GameScrollMenuPaintable" "ColorChangeListener")


(JR.classPackage "GameScrollMenuPaintable" "org.allbinary.game.paint")

