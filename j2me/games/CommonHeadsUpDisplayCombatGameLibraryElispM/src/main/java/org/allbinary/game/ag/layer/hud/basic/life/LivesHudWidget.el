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
;;;; package org.allbinary.game.ag.layer.hud.basic.life

(defclass LivesHudWidget (BasicHud)
  ((f_lifeInterface :initform nil)
   (f_xArray :initform nil)
   (f_animationInterface :initform nil)))

(JR.registerInterfaces (quote LivesHudWidget) (quote (PaintableInterface )))

    
(defun LivesHudWidget.jnew_4 (l_animationInterface l_lifeInterface l_location l_direction)
  (let ((this (make-instance 'LivesHudWidget)))
    (LivesHudWidget.jinit_4 this l_animationInterface l_lifeInterface l_location l_direction)
    this))

(defun LivesHudWidget.jinit_4 (this l_animationInterface l_lifeInterface l_location l_direction)
  (let (l_size)
    (cl-block jreturn
        (progn (JR.superInit "BasicHud" 4 this l_location l_direction 2 (slot-value (BasicColorFactory.jm_getInstance_0) 'f_WHITE))
    
    
     nil)
        (setf (JR.lexicalField this 'f_lifeInterface) l_lifeInterface)
        (setf l_size (JR.i32 (jm_getMaxlives_0 (jm_getLifeInterface_0 this))))
        (setf (JR.lexicalField this 'f_xArray) (JR.tagArray "I" (JR.newArray 0 l_size)))
        (setf (JR.lexicalField this 'f_animationInterface) l_animationInterface)
        (setf (JR.lexicalField this 'f_updateMaxWidth) (JR.i32 (* (JR.i32 (jm_getMaxlives_0 (JR.lexicalField this 'f_lifeInterface))) 16)))
        (setf (JR.lexicalField this 'f_updateMaxHeight) 16)))
  this)

    
(unless (fboundp 'jm_updateMeasurement_1) (cl-defgeneric jm_updateMeasurement_1 (this p1)))
(cl-defmethod jm_updateMeasurement_1 ((this LivesHudWidget) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let (l_maxLives l_index)
    (cl-block jreturn
        (JR.superCall (quote BasicHud) (function jm_updateMeasurement_1) this l_graphics)
        (setf l_maxLives (JR.i32 (jm_getMaxlives_0 (jm_getLifeInterface_0 this))))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_maxLives)
                (cl-block jcontinue
            (setf (aref (JR.lexicalField this 'f_xArray) l_index) (JR.i32 (+ (jm_getX_0 this) (JR.i32 (* l_index 16))))))
                (setf l_index (JR.i32 (+ l_index 1))))))))))

    
(unless (fboundp 'jm_onDisplayChangeEvent_1) (cl-defgeneric jm_onDisplayChangeEvent_1 (this p1)))
(cl-defmethod jm_onDisplayChangeEvent_1 ((this LivesHudWidget) l_displayChangeEvent)
  (if (or (and l_displayChangeEvent (with-no-warnings (cl-next-method-p)) (cl-find-class 'DisplayChangeEvent) (not (JR.instanceOf l_displayChangeEvent 'DisplayChangeEvent)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote BasicHud) (function jm_onDisplayChangeEvent_1) this l_displayChangeEvent)
        (setf (JR.lexicalField this 'f_myFontProcessor) (JR.lexicalField this 'f_updateMyFontProcessor))))))

    
(unless (fboundp 'jm_setX_1) (cl-defgeneric jm_setX_1 (this p1)))
(cl-defmethod jm_setX_1 ((this LivesHudWidget) l_x)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote BasicHud) (function jm_setX_1) this l_x)
        (setf (JR.lexicalField this 'f_myFontProcessor) (JR.lexicalField this 'f_updateMyFontProcessor)))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this LivesHudWidget) l_graphics)
  (let (l_index)
    (cl-block jreturn
        (jm_process_1 (JR.lexicalField this 'f_myFontProcessor) l_graphics)
        (progn
            (setf l_index (JR.i32 (jm_get_0 (jm_getLifeInterface_0 this))))
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (jm_paintXY_3 (JR.lexicalField this 'f_animationInterface) l_graphics (aref (JR.lexicalField this 'f_xArray) l_index) (jm_getY_0 this)))))))))

    
(unless (fboundp 'jm_paintThreed_1) (cl-defgeneric jm_paintThreed_1 (this p1)))
(cl-defmethod jm_paintThreed_1 ((this LivesHudWidget) l_graphics)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getLifeInterface_0) (cl-defgeneric jm_getLifeInterface_0 (this)))
(cl-defmethod jm_getLifeInterface_0 ((this LivesHudWidget))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_lifeInterface)))))
(JR.inheritStatics "LivesHudWidget" "BasicHud")
(JR.inheritStatics "LivesHudWidget" "PaintableInterface")


(JR.classPackage "LivesHudWidget" "org.allbinary.game.ag.layer.hud.basic.life")

