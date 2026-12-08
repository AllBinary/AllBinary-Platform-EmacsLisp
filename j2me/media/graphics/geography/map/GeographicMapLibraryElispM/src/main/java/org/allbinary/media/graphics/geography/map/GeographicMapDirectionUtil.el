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

(defclass GeographicMapDirectionUtil (JObject)
  ((f_MESSAGE :initform nil)
   (f_ERROR :initform nil)
   (f_EQUAL :initform nil)))

(defvar GeographicMapDirectionUtil.jcell_instance :jnone)
(defun GeographicMapDirectionUtil.jstatic_instance ()
  (when (eq GeographicMapDirectionUtil.jcell_instance :jnone) (setq GeographicMapDirectionUtil.jcell_instance nil) (setq GeographicMapDirectionUtil.jcell_instance (GeographicMapDirectionUtil.jnew_0)))
  GeographicMapDirectionUtil.jcell_instance)
(defun GeographicMapDirectionUtil.jset_instance (value) (setq GeographicMapDirectionUtil.jcell_instance value))
(gv-define-simple-setter GeographicMapDirectionUtil.jstatic_instance GeographicMapDirectionUtil.jset_instance)

    
(defun GeographicMapDirectionUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (GeographicMapDirectionUtil.jstatic_instance)))))

    
(defun GeographicMapDirectionUtil.jnew_0 ()
  (let ((this (make-instance 'GeographicMapDirectionUtil)))
    (GeographicMapDirectionUtil.jinit_0 this)
    this))

(defun GeographicMapDirectionUtil.jinit_0 (this)
    (setf (slot-value this 'f_MESSAGE) "Cell Position should have been cached!!!")
    (setf (slot-value this 'f_ERROR) "Error: ")
    (setf (slot-value this 'f_EQUAL) " == ")
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getDirectionFromCellPositionToAdjacentCellPosition_2) (cl-defgeneric jm_getDirectionFromCellPositionToAdjacentCellPosition_2 (this p1 p2)))
(cl-defmethod jm_getDirectionFromCellPositionToAdjacentCellPosition_2 ((this GeographicMapDirectionUtil) l_fromGeographicMapCellPosition l_toGeographicMapCellPosition)
  (let (l_fromColumn l_fromRow l_goColumn l_goRow l_directionFactory)
    (cl-block jreturn
        (setf l_fromColumn (jm_getColumn_0 l_fromGeographicMapCellPosition))
        (setf l_fromRow (jm_getRow_0 l_fromGeographicMapCellPosition))
        (setf l_goColumn (jm_getColumn_0 l_toGeographicMapCellPosition))
        (setf l_goRow (jm_getRow_0 l_toGeographicMapCellPosition))
        (setf l_directionFactory (DirectionFactory.jm_getInstance_0))
        (if (= (JR.i32 (- l_fromColumn 1)) l_goColumn)
            (progn
            (cl-return-from jreturn (slot-value l_directionFactory 'f_LEFT)))
            (if (= (JR.i32 (+ l_fromColumn 1)) l_goColumn)
            (progn
            (cl-return-from jreturn (slot-value l_directionFactory 'f_RIGHT)))
            (if (= (JR.i32 (- l_fromRow 1)) l_goRow)
            (progn
            (cl-return-from jreturn (slot-value l_directionFactory 'f_UP)))
            (if (= (JR.i32 (+ l_fromRow 1)) l_goRow)
            (progn
            (cl-return-from jreturn (slot-value l_directionFactory 'f_DOWN)))
            (if (eq l_fromGeographicMapCellPosition l_toGeographicMapCellPosition)
            (progn
            (cl-return-from jreturn (slot-value l_directionFactory 'f_NO_DIRECTION)))
            (if (and (= l_fromRow l_goRow) (= l_fromColumn l_goColumn))
            (progn
            (JR.throw (JR.newException "Exception" (JR.lexicalField this 'f_MESSAGE))))))))))
        (cl-return-from jreturn (slot-value l_directionFactory 'f_NOT_BORDERED_WITH)))))

    
(unless (fboundp 'jm_getEightDirectionFromCellPositionToAdjacentCellPosition_2) (cl-defgeneric jm_getEightDirectionFromCellPositionToAdjacentCellPosition_2 (this p1 p2)))
(cl-defmethod jm_getEightDirectionFromCellPositionToAdjacentCellPosition_2 ((this GeographicMapDirectionUtil) l_fromGeographicMapCellPosition l_toGeographicMapCellPosition)
  (let (l_fromColumn l_fromRow l_goColumn l_goRow l_directionFactory)
    (cl-block jreturn
        (setf l_fromColumn (jm_getColumn_0 l_fromGeographicMapCellPosition))
        (setf l_fromRow (jm_getRow_0 l_fromGeographicMapCellPosition))
        (setf l_goColumn (jm_getColumn_0 l_toGeographicMapCellPosition))
        (setf l_goRow (jm_getRow_0 l_toGeographicMapCellPosition))
        (setf l_directionFactory (DirectionFactory.jm_getInstance_0))
        (if (= l_fromRow l_goRow)
            (progn
            (if (= (JR.i32 (- l_fromColumn 1)) l_goColumn)
                (progn
                (cl-return-from jreturn (slot-value l_directionFactory 'f_LEFT)))
                (if (= (JR.i32 (+ l_fromColumn 1)) l_goColumn)
                (progn
                (cl-return-from jreturn (slot-value l_directionFactory 'f_RIGHT))))))
            (if (= (JR.i32 (- l_fromRow 1)) l_goRow)
            (progn
            (if (= l_fromColumn l_goColumn)
                (progn
                (cl-return-from jreturn (slot-value l_directionFactory 'f_UP))))
            (if (= (JR.i32 (- l_fromColumn 1)) l_goColumn)
                (progn
                (cl-return-from jreturn (slot-value l_directionFactory 'f_UP_LEFT)))
                (if (= (JR.i32 (+ l_fromColumn 1)) l_goColumn)
                (progn
                (cl-return-from jreturn (slot-value l_directionFactory 'f_UP_RIGHT))))))
            (if (= (JR.i32 (+ l_fromRow 1)) l_goRow)
            (progn
            (if (= l_fromColumn l_goColumn)
                (progn
                (cl-return-from jreturn (slot-value l_directionFactory 'f_DOWN))))
            (if (= (JR.i32 (- l_fromColumn 1)) l_goColumn)
                (progn
                (cl-return-from jreturn (slot-value l_directionFactory 'f_DOWN_LEFT)))
                (if (= (JR.i32 (+ l_fromColumn 1)) l_goColumn)
                (progn
                (cl-return-from jreturn (slot-value l_directionFactory 'f_DOWN_RIGHT))))))
            (if (eq l_fromGeographicMapCellPosition l_toGeographicMapCellPosition)
            (progn
            (cl-return-from jreturn (slot-value l_directionFactory 'f_NO_DIRECTION)))
            (if (and (= l_fromRow l_goRow) (= l_fromColumn l_goColumn))
            (progn
            (JR.throw (JR.newException "Exception" (JR.lexicalField this 'f_MESSAGE)))))))))
        (cl-return-from jreturn (slot-value l_directionFactory 'f_NOT_BORDERED_WITH)))))

    
(unless (fboundp 'jm_getDirectionFromCellPositionToCellPosition_2) (cl-defgeneric jm_getDirectionFromCellPositionToCellPosition_2 (this p1 p2)))
(cl-defmethod jm_getDirectionFromCellPositionToCellPosition_2 ((this GeographicMapDirectionUtil) l_fromGeographicMapCellPosition l_toGeographicMapCellPosition)
  (let (l_fromColumn l_fromRow l_goColumn l_goRow l_directionFactory l_stringMaker l_string)
    (cl-block jreturn
        (setf l_fromColumn (jm_getColumn_0 l_fromGeographicMapCellPosition))
        (setf l_fromRow (jm_getRow_0 l_fromGeographicMapCellPosition))
        (setf l_goColumn (jm_getColumn_0 l_toGeographicMapCellPosition))
        (setf l_goRow (jm_getRow_0 l_toGeographicMapCellPosition))
        (setf l_directionFactory (DirectionFactory.jm_getInstance_0))
        (if (> l_fromColumn l_goColumn)
            (progn
            (cl-return-from jreturn (slot-value l_directionFactory 'f_LEFT)))
            (if (< l_fromColumn l_goColumn)
            (progn
            (cl-return-from jreturn (slot-value l_directionFactory 'f_RIGHT)))
            (if (> l_fromRow l_goRow)
            (progn
            (cl-return-from jreturn (slot-value l_directionFactory 'f_UP)))
            (if (< l_fromRow l_goRow)
            (progn
            (cl-return-from jreturn (slot-value l_directionFactory 'f_DOWN)))))))
        (setf l_stringMaker (StringMaker.jnew_0))
        (setf l_string (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 l_stringMaker (CellPosition.jm_toStringCellPosition_1 l_fromGeographicMapCellPosition)) " == ") (CellPosition.jm_toStringCellPosition_1 l_toGeographicMapCellPosition))))
        (jm_delete_2 l_stringMaker 0 (jm_length_0 l_stringMaker))
        (JR.throw (JR.newException "Exception" (jm_toString_0 (jm_append_1 (jm_append_1 l_stringMaker "Error: ") l_string)))))))

    
(unless (fboundp 'jm_getEightDirectionFromCellPositionToCellPosition_2) (cl-defgeneric jm_getEightDirectionFromCellPositionToCellPosition_2 (this p1 p2)))
(cl-defmethod jm_getEightDirectionFromCellPositionToCellPosition_2 ((this GeographicMapDirectionUtil) l_fromGeographicMapCellPosition l_toGeographicMapCellPosition)
  (let (l_fromColumn l_fromRow l_goColumn l_goRow l_directionFactory l_stringBuffer)
    (cl-block jreturn
        (setf l_fromColumn (jm_getColumn_0 l_fromGeographicMapCellPosition))
        (setf l_fromRow (jm_getRow_0 l_fromGeographicMapCellPosition))
        (setf l_goColumn (jm_getColumn_0 l_toGeographicMapCellPosition))
        (setf l_goRow (jm_getRow_0 l_toGeographicMapCellPosition))
        (setf l_directionFactory (DirectionFactory.jm_getInstance_0))
        (if (eq l_fromGeographicMapCellPosition l_toGeographicMapCellPosition)
            (progn
            (cl-return-from jreturn (slot-value l_directionFactory 'f_NO_DIRECTION)))
            (if (= l_fromRow l_goRow)
            (progn
            (if (> l_fromColumn l_goColumn)
                (progn
                (cl-return-from jreturn (slot-value l_directionFactory 'f_LEFT)))
                (if (< l_fromColumn l_goColumn)
                (progn
                (cl-return-from jreturn (slot-value l_directionFactory 'f_RIGHT))))))
            (if (> l_fromRow l_goRow)
            (progn
            (if (> l_fromColumn l_goColumn)
                (progn
                (cl-return-from jreturn (slot-value l_directionFactory 'f_UP_LEFT)))
                (if (< l_fromColumn l_goColumn)
                (progn
                (cl-return-from jreturn (slot-value l_directionFactory 'f_UP_RIGHT)))
                (if (= l_fromColumn l_goColumn)
                (progn
                (cl-return-from jreturn (slot-value l_directionFactory 'f_UP)))))))
            (if (< l_fromRow l_goRow)
            (progn
            (if (> l_fromColumn l_goColumn)
                (progn
                (cl-return-from jreturn (slot-value l_directionFactory 'f_DOWN_LEFT)))
                (if (< l_fromColumn l_goColumn)
                (progn
                (cl-return-from jreturn (slot-value l_directionFactory 'f_DOWN_RIGHT)))
                (if (= l_fromColumn l_goColumn)
                (progn
                (cl-return-from jreturn (slot-value l_directionFactory 'f_DOWN)))))))))))
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_ERROR))
        (jm_append_1 l_stringBuffer (CellPosition.jm_toStringCellPosition_1 l_fromGeographicMapCellPosition))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_EQUAL))
        (jm_append_1 l_stringBuffer (CellPosition.jm_toStringCellPosition_1 l_toGeographicMapCellPosition))
        (JR.throw (JR.newException "Exception" (jm_toString_0 l_stringBuffer))))))


(JR.classPackage "GeographicMapDirectionUtil" "org.allbinary.media.graphics.geography.map")

