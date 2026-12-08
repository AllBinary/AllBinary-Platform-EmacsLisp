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
;;;; package org.allbinary.media.graphics.geography.map.racetrack

(defclass RaceTracksPathPrinter (JObject)
  ())

(defun RaceTracksPathPrinter.jnew_0 ()
  (let ((this (make-instance 'RaceTracksPathPrinter)))
    (RaceTracksPathPrinter.jinit_0 this)
    this))

(defun RaceTracksPathPrinter.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_printPath_1) (cl-defgeneric jm_printPath_1 (this p1)))
(cl-defmethod jm_printPath_1 ((this RaceTracksPathPrinter) l_list)
  (let (l_size l_anyType l_index)
    (cl-block jreturn
        (setf l_size (jm_size_0 l_list))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_anyType (jm_get_1 l_list l_index))
            (PreLogUtil.jm_put_3 (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "pathList.add(cellPositionFactory.getInstance") (JR.toString l_anyType)) ");")) this "printPath"))
                (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(unless (fboundp 'jm_printPaths_1) (cl-defgeneric jm_printPaths_1 (this p1)))
(cl-defmethod jm_printPaths_1 ((this RaceTracksPathPrinter) l_list)
  (let (l_size l_index)
    (cl-block jreturn
        (setf l_size (jm_size_0 l_list))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (JR.println (jm_toString_0 (jm_append_1 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) " Path ") l_index) (slot-value (CommonLabels.jm_getInstance_0) 'f_COLON_SEP))))
            (jm_printPath_1 this (jm_get_1 l_list l_index)))
                (setf l_index (JR.i32 (+ l_index 1)))))))))


(JR.classPackage "RaceTracksPathPrinter" "org.allbinary.media.graphics.geography.map.racetrack")

