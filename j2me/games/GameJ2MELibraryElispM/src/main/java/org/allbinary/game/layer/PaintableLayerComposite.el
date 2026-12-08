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
;;;; package org.allbinary.game.layer

(defclass PaintableLayerComposite (Paintable)
  ((f_paintableArray :initform nil)))

    
(defun PaintableLayerComposite.jnew_1 (l_paintableArray)
  (let ((this (make-instance 'PaintableLayerComposite)))
    (PaintableLayerComposite.jinit_1 this l_paintableArray)
    this))

(defun PaintableLayerComposite.jinit_1 (this l_paintableArray)
  (JR.superInit "Paintable" 0 this)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_paintableArray) l_paintableArray)))
  this)

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this PaintableLayerComposite) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let (l_index)
    (cl-block jreturn
        (progn
            (setf l_index (length (JR.lexicalField this 'f_paintableArray)))
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (jm_paint_1 (aref (JR.lexicalField this 'f_paintableArray) l_index) l_graphics)))))))))

    
(unless (fboundp 'jm_paintThreed_1) (cl-defgeneric jm_paintThreed_1 (this p1)))
(cl-defmethod jm_paintThreed_1 ((this PaintableLayerComposite) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let (l_paintableInterface l_index)
    (cl-block jreturn
        (setf l_paintableInterface nil)
        (progn
            (setf l_index (length (JR.lexicalField this 'f_paintableArray)))
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (setf l_paintableInterface (aref (JR.lexicalField this 'f_paintableArray) l_index))
            (jm_paintThreed_1 l_paintableInterface l_graphics)))))))))
(JR.inheritStatics "PaintableLayerComposite" "Paintable")


(JR.classPackage "PaintableLayerComposite" "org.allbinary.game.layer")

