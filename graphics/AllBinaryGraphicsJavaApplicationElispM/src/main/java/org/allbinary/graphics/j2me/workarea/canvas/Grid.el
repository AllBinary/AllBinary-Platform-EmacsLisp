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
;;;; package org.allbinary.graphics.j2me.workarea.canvas

(defclass Grid (JObject)
  ((f_grid :initform nil)
   (f_isGridOn :initform nil)
   (f_isGridPossible :initform nil)
   (f_zoom :initform 0)
   (f_isChanged :initform nil)))

    
(defun Grid.jnew_0 ()
  (let ((this (make-instance 'Grid)))
    (Grid.jinit_0 this)
    this))

(defun Grid.jinit_0 (this)
    
    (setf (slot-value this 'f_isGridOn) t)
    (setf (slot-value this 'f_isGridPossible) nil)
    (setf (slot-value this 'f_zoom) 3)
    (setf (slot-value this 'f_isChanged) t)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun Grid.jnew_1 (l_grid)
  (let ((this (make-instance 'Grid)))
    (Grid.jinit_1 this l_grid)
    this))

(defun Grid.jinit_1 (this l_grid)
    
    (setf (slot-value this 'f_isGridOn) t)
    (setf (slot-value this 'f_isGridPossible) nil)
    (setf (slot-value this 'f_zoom) 3)
    (setf (slot-value this 'f_isChanged) t)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_grid) (slot-value l_grid 'f_grid))
        (jm_showGrid_1 this (slot-value l_grid 'f_isGridOn))
        (setf (JR.lexicalField this 'f_isGridPossible) (slot-value l_grid 'f_isGridPossible))
        (jm_setZoom_1 this (jm_getZoom_0 l_grid))))
  this)

    
(unless (fboundp 'jm_isGridOn_0) (cl-defgeneric jm_isGridOn_0 (this)))
(cl-defmethod jm_isGridOn_0 ((this Grid))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_isGridOn)))))

    
(unless (fboundp 'jm_isGridPossible_0) (cl-defgeneric jm_isGridPossible_0 (this)))
(cl-defmethod jm_isGridPossible_0 ((this Grid))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_isGridPossible)))))

    
(unless (fboundp 'jm_getGrid_0) (cl-defgeneric jm_getGrid_0 (this)))
(cl-defmethod jm_getGrid_0 ((this Grid))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_grid)))))

    
(unless (fboundp 'jm_getZoom_0) (cl-defgeneric jm_getZoom_0 (this)))
(cl-defmethod jm_getZoom_0 ((this Grid))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_zoom)))))

    
(unless (fboundp 'jm_showGrid_1) (cl-defgeneric jm_showGrid_1 (this p1)))
(cl-defmethod jm_showGrid_1 ((this Grid) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_isGridOn) l_value))))

    
(unless (fboundp 'jm_setZoom_1) (cl-defgeneric jm_setZoom_1 (this p1)))
(cl-defmethod jm_setZoom_1 ((this Grid) l_zoom)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_zoom) l_zoom)
        (if (< (JR.lexicalField this 'f_zoom) 1)
            (progn
            (setf l_zoom 1)))
        (setf (JR.lexicalField this 'f_isChanged) t))))


(JR.classPackage "Grid" "org.allbinary.graphics.j2me.workarea.canvas")

