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

(defclass GeographicMapCellHistoryProgress (GeographicMapCellHistoryProgressBase)
  ((f_totalVisitedArray :initform nil)
   (f_geographicMapCellHistoryArray :initform nil)))

    
(defun GeographicMapCellHistoryProgress.jnew_1 (l_geographicMapCellHistoryArray)
  (let ((this (make-instance 'GeographicMapCellHistoryProgress)))
    (GeographicMapCellHistoryProgress.jinit_1 this l_geographicMapCellHistoryArray)
    this))

(defun GeographicMapCellHistoryProgress.jinit_1 (this l_geographicMapCellHistoryArray)
  (JR.superInit "GeographicMapCellHistoryProgressBase" 0 this)
    (setf (slot-value this 'f_totalVisitedArray) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_INT_ARRAY))
    (setf (slot-value this 'f_geographicMapCellHistoryArray) (GeographicMapCellHistory.jstatic_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_geographicMapCellHistoryArray) l_geographicMapCellHistoryArray)
        (jm_init_0 this)))
  this)

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this GeographicMapCellHistoryProgress))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_totalVisitedArray) (JR.tagArray "I" (JR.newArray 0 (length (JR.lexicalField this 'f_geographicMapCellHistoryArray))))))))

    
(unless (fboundp 'jm_isAnyProgress_0) (cl-defgeneric jm_isAnyProgress_0 (this)))
(cl-defmethod jm_isAnyProgress_0 ((this GeographicMapCellHistoryProgress))
  (let (l_isProgressing l_size l_currentTotalVisited l_totalVisited l_index)
    (cl-block jreturn
        (setf l_isProgressing nil)
        (setf l_size (length (JR.lexicalField this 'f_geographicMapCellHistoryArray)))
        (setf l_currentTotalVisited 0)
        (setf l_totalVisited 0)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_totalVisited (jm_getTotalVisited_0 (aref (JR.lexicalField this 'f_geographicMapCellHistoryArray) l_index)))
            (setf l_currentTotalVisited (aref (JR.lexicalField this 'f_totalVisitedArray) l_index))
            (if (< l_currentTotalVisited l_totalVisited)
                (progn
                (setf l_isProgressing t)
                (setf (aref (JR.lexicalField this 'f_totalVisitedArray) l_index) l_totalVisited))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_isProgressing))))
(JR.inheritStatics "GeographicMapCellHistoryProgress" "GeographicMapCellHistoryProgressBase")


(JR.classPackage "GeographicMapCellHistoryProgress" "org.allbinary.media.graphics.geography.map")

