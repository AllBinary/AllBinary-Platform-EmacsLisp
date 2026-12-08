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
;;;; package org.allbinary.media.graphics.geography.map

(defclass GeographicMapCellPosition (CellPosition)
  ((f_point :initform nil)
   (f_midPoint :initform nil)))

    
(defun GeographicMapCellPosition.jnew_6 (l_column l_row l_columns l_rows l_width l_height)
  (let ((this (make-instance 'GeographicMapCellPosition)))
    (GeographicMapCellPosition.jinit_6 this l_column l_row l_columns l_rows l_width l_height)
    this))

(defun GeographicMapCellPosition.jinit_6 (this l_column l_row l_columns l_rows l_width l_height)
  (let (l_x l_y l_pointFactory)
    (cl-block jreturn
        (progn (JR.superInit "CellPosition" 4 this l_column l_row l_columns l_rows)
    
     nil)
        (setf l_x (JR.i32 (* (jm_getColumn_0 this) l_width)))
        (setf l_y (JR.i32 (* (jm_getRow_0 this) l_height)))
        (setf l_pointFactory (PointFactory.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_point) (jm_createXY_2 l_pointFactory l_x l_y))
        (setf (JR.lexicalField this 'f_midPoint) (jm_createXY_2 l_pointFactory (JR.i32 (+ l_x (ash l_width (- (logand 1 31))))) (JR.i32 (+ l_y (ash l_height (- (logand 1 31)))))))))
  this)

    
(unless (fboundp 'jm_getPoint_0) (cl-defgeneric jm_getPoint_0 (this)))
(cl-defmethod jm_getPoint_0 ((this GeographicMapCellPosition))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_point)))))

    
(unless (fboundp 'jm_getMidPoint_0) (cl-defgeneric jm_getMidPoint_0 (this)))
(cl-defmethod jm_getMidPoint_0 ((this GeographicMapCellPosition))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_midPoint)))))

    
(unless (fboundp 'jm_setMidPoint_1) (cl-defgeneric jm_setMidPoint_1 (this p1)))
(cl-defmethod jm_setMidPoint_1 ((this GeographicMapCellPosition) l_midPoint)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_midPoint) l_midPoint))))
(JR.inheritStatics "GeographicMapCellPosition" "CellPosition")


(JR.classPackage "GeographicMapCellPosition" "org.allbinary.media.graphics.geography.map")

