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

(defclass GeographicMapCellHistory (JObject)
  ((f_logUtil :initform nil)
   (f_booleanFactory :initform nil)
   (f_list :initform nil)
   (f_visitedList :initform nil)
   (f_MISSED_INFO :initform nil)
   (f_animation :initform nil)
   (f_myFontProcessor :initform nil)
   (f_totalVisited :initform 0)
   (f_halfWidth :initform 0)
   (f_fontHeight :initform 0)
   (f_RED :initform 0)))

(JR.registerInterfaces (quote GeographicMapCellHistory) (quote (UpdateMyFontInterface )))

(defvar GeographicMapCellHistory.jcell_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY :jnone)
(defun GeographicMapCellHistory.jstatic_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY ()
  (when (eq GeographicMapCellHistory.jcell_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY :jnone) (setq GeographicMapCellHistory.jcell_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY nil) (setq GeographicMapCellHistory.jcell_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY (JR.newArray nil 0)))
  GeographicMapCellHistory.jcell_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY)
(defun GeographicMapCellHistory.jset_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY (value) (setq GeographicMapCellHistory.jcell_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY value))
(gv-define-simple-setter GeographicMapCellHistory.jstatic_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY GeographicMapCellHistory.jset_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY)

    
(defun GeographicMapCellHistory.jnew_0 ()
  (let ((this (make-instance 'GeographicMapCellHistory)))
    (GeographicMapCellHistory.jinit_0 this)
    this))

(defun GeographicMapCellHistory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_booleanFactory) (BooleanFactory.jm_getInstance_0))
    
    
    (setf (slot-value this 'f_MISSED_INFO) "Missed")
    (setf (slot-value this 'f_animation) (TextAnimation.jnew_2 (JR.lexicalField this 'f_MISSED_INFO) (AnimationBehavior.jm_getInstance_0)))
    (setf (slot-value this 'f_myFontProcessor) (UpdateMyFontProcessor.jnew_1 this))
    
    (setf (slot-value this 'f_halfWidth) 0)
    (setf (slot-value this 'f_fontHeight) 0)
    (setf (slot-value this 'f_RED) (jm_intValue_0 (slot-value (BasicColorFactory.jm_getInstance_0) 'f_RED)))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_list) (BasicArrayListD.jnew_0))
        (setf (JR.lexicalField this 'f_visitedList) (BasicArrayListD.jnew_0))
        (jm_init_0 this)))
  this)

    
(unless (fboundp 'jm_updateMeasurement_1) (cl-defgeneric jm_updateMeasurement_1 (this p1)))
(cl-defmethod jm_updateMeasurement_1 ((this GeographicMapCellHistory) l_graphics)
  (let (l_font)
    (cl-block jreturn
        (setf l_font (jm_getFont_0 l_graphics))
        (setf (JR.lexicalField this 'f_fontHeight) (jm_getHeight_0 l_font))
        (setf (JR.lexicalField this 'f_myFontProcessor) (MyFontProcessor.jm_getInstance_0)))))

    
(unless (fboundp 'jm_getTotalVisited_0) (cl-defgeneric jm_getTotalVisited_0 (this)))
(cl-defmethod jm_getTotalVisited_0 ((this GeographicMapCellHistory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_totalVisited)))))

    
(unless (fboundp 'jm_getTotalNotVisited_0) (cl-defgeneric jm_getTotalNotVisited_0 (this)))
(cl-defmethod jm_getTotalNotVisited_0 ((this GeographicMapCellHistory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (- (jm_getSize_0 this) (JR.lexicalField this 'f_totalVisited)))))))

    
(unless (fboundp 'jm_getSize_0) (cl-defgeneric jm_getSize_0 (this)))
(cl-defmethod jm_getSize_0 ((this GeographicMapCellHistory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_size_0 (JR.lexicalField this 'f_list))))))

    
(unless (fboundp 'jm_trackAll_1) (cl-defgeneric jm_trackAll_1 (this p1)))
(cl-defmethod jm_trackAll_1 ((this GeographicMapCellHistory) l_list)
  (let (l_size l_geographicMapCellPosition l_index)
    (cl-block jreturn
        (setf l_size (jm_size_0 l_list))
        (jm_ensureCapacity_1 (JR.lexicalField this 'f_list) l_size)
        (jm_ensureCapacity_1 (JR.lexicalField this 'f_visitedList) l_size)
        (setf l_geographicMapCellPosition nil)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_geographicMapCellPosition (jm_get_1 l_list l_index))
            (jm_track_1 this l_geographicMapCellPosition))
                (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(unless (fboundp 'jm_track_1) (cl-defgeneric jm_track_1 (this p1)))
(cl-defmethod jm_track_1 ((this GeographicMapCellHistory) l_geographicMapCellPosition)
  (let ()
    (cl-block jreturn
        (if (not (jm_contains_1 (JR.lexicalField this 'f_list) l_geographicMapCellPosition))
            (progn
            (jm_add_1 (JR.lexicalField this 'f_list) l_geographicMapCellPosition)
            (jm_add_1 (JR.lexicalField this 'f_visitedList) (slot-value (JR.lexicalField this 'f_booleanFactory) 'f_FALSE)))))))

    
(unless (fboundp 'jm_getTracked_0) (cl-defgeneric jm_getTracked_0 (this)))
(cl-defmethod jm_getTracked_0 ((this GeographicMapCellHistory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_list)))))

    
(unless (fboundp 'jm_getVisited_0) (cl-defgeneric jm_getVisited_0 (this)))
(cl-defmethod jm_getVisited_0 ((this GeographicMapCellHistory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_visitedList)))))

    
(unless (fboundp 'jm_getAfterIfNotLast_1) (cl-defgeneric jm_getAfterIfNotLast_1 (this p1)))
(cl-defmethod jm_getAfterIfNotLast_1 ((this GeographicMapCellHistory) l_geographicMapCellPosition)
  (let (l_localList l_index)
    (cl-block jreturn
        (setf l_localList (JR.lexicalField this 'f_list))
        (setf l_index (jm_indexOf_1 l_localList l_geographicMapCellPosition))
        (if (> (jm_size_0 l_localList) (JR.i32 (+ l_index 1)))
            (progn
            (cl-return-from jreturn (jm_get_1 l_localList (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_geographicMapCellPosition))))

    
(unless (fboundp 'jm_getFirstUnvisited_0) (cl-defgeneric jm_getFirstUnvisited_0 (this)))
(cl-defmethod jm_getFirstUnvisited_0 ((this GeographicMapCellHistory))
  (let (l_localList l_localVisitedList l_size l_value l_index)
    (cl-block jreturn
        (setf l_localList (JR.lexicalField this 'f_list))
        (setf l_localVisitedList (JR.lexicalField this 'f_visitedList))
        (setf l_size (jm_size_0 l_localVisitedList))
        (setf l_value nil)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_value (jm_get_1 (JR.lexicalField this 'f_visitedList) l_index))
            (if (eq l_value (slot-value (JR.lexicalField this 'f_booleanFactory) 'f_FALSE))
                (progn
                (cl-return-from jreturn (jm_get_1 l_localList l_index)))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn (jm_get_1 l_localList 0)))))

    
(unless (fboundp 'jm_getFirstUnvisitedIndex_0) (cl-defgeneric jm_getFirstUnvisitedIndex_0 (this)))
(cl-defmethod jm_getFirstUnvisitedIndex_0 ((this GeographicMapCellHistory))
  (let (l_localVisitedList l_size l_value l_index)
    (cl-block jreturn
        (setf l_localVisitedList (JR.lexicalField this 'f_visitedList))
        (setf l_size (jm_size_0 l_localVisitedList))
        (setf l_value nil)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_value (jm_get_1 (JR.lexicalField this 'f_visitedList) l_index))
            (if (eq l_value (slot-value (JR.lexicalField this 'f_booleanFactory) 'f_FALSE))
                (progn
                (cl-return-from jreturn l_index))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn 0))))

    
(unless (fboundp 'jm_getInPathButNotTracked_1) (cl-defgeneric jm_getInPathButNotTracked_1 (this p1)))
(cl-defmethod jm_getInPathButNotTracked_1 ((this GeographicMapCellHistory) l_pathList)
  (let (l_inPathButNotTrackedList l_localList l_size l_geographicMapCellPosition l_index)
    (cl-block jreturn
        (setf l_inPathButNotTrackedList (BasicArrayListD.jnew_0))
        (setf l_localList (JR.lexicalField this 'f_list))
        (setf l_size (jm_size_0 l_pathList))
        (setf l_geographicMapCellPosition nil)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_geographicMapCellPosition (jm_get_1 l_pathList l_index))
            (if (not (jm_contains_1 l_localList l_geographicMapCellPosition))
                (progn
                (jm_add_1 l_inPathButNotTrackedList l_geographicMapCellPosition))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_inPathButNotTrackedList))))

    
(unless (fboundp 'jm_isVisited_1) (cl-defgeneric jm_isVisited_1 (this p1)))
(cl-defmethod jm_isVisited_1 ((this GeographicMapCellHistory) l_geographicMapCellPosition)
  (let (l_index l_value)
    (cl-block jreturn
        (setf l_index (jm_indexOf_1 (JR.lexicalField this 'f_list) l_geographicMapCellPosition))
        (if (/= l_index (JR.i32 (- 1)))
            (progn
            (setf l_value (jm_get_1 (JR.lexicalField this 'f_visitedList) l_index))
            (if (eq l_value (slot-value (JR.lexicalField this 'f_booleanFactory) 'f_TRUE))
                (progn
                (cl-return-from jreturn t))))
            (progn
            nil))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_visit_1) (cl-defgeneric jm_visit_1 (this p1)))
(cl-defmethod jm_visit_1 ((this GeographicMapCellHistory) l_geographicMapCellPosition)
  (let (l_index l_value l_TRUE)
    (cl-block jreturn
        (setf l_index (jm_indexOf_1 (JR.lexicalField this 'f_list) l_geographicMapCellPosition))
        (setf l_value nil)
        (if (/= l_index (JR.i32 (- 1)))
            (progn
            (setf l_value (jm_get_1 (JR.lexicalField this 'f_visitedList) l_index))
            (setf l_TRUE (slot-value (JR.lexicalField this 'f_booleanFactory) 'f_TRUE))
            (if (not (eq l_value l_TRUE))
                (progn
                (jm_set_2 (JR.lexicalField this 'f_visitedList) l_index l_TRUE)
                (setf (JR.lexicalField this 'f_totalVisited) (JR.i32 (+ (JR.lexicalField this 'f_totalVisited) 1)))
                (cl-return-from jreturn t))))
            (progn
            nil))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_isAllVisited_0) (cl-defgeneric jm_isAllVisited_0 (this)))
(cl-defmethod jm_isAllVisited_0 ((this GeographicMapCellHistory))
  (let ()
    (cl-block jreturn
        (if (= (JR.lexicalField this 'f_totalVisited) (JR.i32 (- (jm_getSize_0 this) 1)))
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_isAllVisited2_0) (cl-defgeneric jm_isAllVisited2_0 (this)))
(cl-defmethod jm_isAllVisited2_0 ((this GeographicMapCellHistory))
  (let ()
    (cl-block jreturn
        (if (= (JR.lexicalField this 'f_totalVisited) (jm_getSize_0 this))
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_isPortionVisited_1) (cl-defgeneric jm_isPortionVisited_1 (this p1)))
(cl-defmethod jm_isPortionVisited_1 ((this GeographicMapCellHistory) l_basicDecimal)
  (let (l_size l_numberRequired l_numberNotVisited)
    (cl-block jreturn
        (setf l_size (jm_getSize_0 this))
        (setf l_numberRequired (JR.idiv (JR.i32 (ash l_size (logand (jm_getScaledFactor_0 l_basicDecimal) 31))) (JR.i32 (jm_getUnscaled_0 l_basicDecimal))))
        (setf l_numberNotVisited (JR.i32 (- (JR.i32 (- (jm_getSize_0 this) 1)) (JR.lexicalField this 'f_totalVisited))))
        (if (> (JR.i32 (- l_size l_numberNotVisited)) l_numberRequired)
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_reset_0) (cl-defgeneric jm_reset_0 (this)))
(cl-defmethod jm_reset_0 ((this GeographicMapCellHistory))
  (let (l_localVisitedList l_localFalseBoolean l_size l_index)
    (cl-block jreturn
        (setf l_localVisitedList (JR.lexicalField this 'f_visitedList))
        (setf l_localFalseBoolean (slot-value (JR.lexicalField this 'f_booleanFactory) 'f_FALSE))
        (setf l_size (jm_size_0 l_localVisitedList))
        (progn
            (setf l_index (JR.i32 (- l_size 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (jm_set_2 l_localVisitedList l_index l_localFalseBoolean))
                (setf l_index (JR.i32 (- l_index 1))))))
        (setf (JR.lexicalField this 'f_totalVisited) 0))))

    
(unless (fboundp 'jm_paintNotVisitedRelativeToPoint_3) (cl-defgeneric jm_paintNotVisitedRelativeToPoint_3 (this p1 p2 p3)))
(cl-defmethod jm_paintNotVisitedRelativeToPoint_3 ((this GeographicMapCellHistory) l_graphics l_tiledLayer l_point)
  (let (l_x l_y l_height)
    (cl-block jreturn
        (setf l_x (JR.i32 (- (jm_getX_0 l_point) (jm_getXP_0 l_tiledLayer))))
        (setf l_y (JR.i32 (- (jm_getY_0 l_point) (jm_getYP_0 l_tiledLayer))))
        (if (= (JR.lexicalField this 'f_halfWidth) 0)
            (progn
            (setf (JR.lexicalField this 'f_halfWidth) (ash (jm_stringWidth_1 (jm_getFont_0 l_graphics) (JR.lexicalField this 'f_MISSED_INFO)) (- (logand 1 31))))))
        (setf l_height (JR.i32 (* 2 (JR.lexicalField this 'f_fontHeight))))
        (jm_paintXY_3 (JR.lexicalField this 'f_animation) l_graphics (JR.i32 (+ l_x (JR.lexicalField this 'f_halfWidth))) (JR.i32 (+ l_y l_height))))))

    
(unless (fboundp 'jm_paintNotVisited_2) (cl-defgeneric jm_paintNotVisited_2 (this p1 p2)))
(cl-defmethod jm_paintNotVisited_2 ((this GeographicMapCellHistory) l_graphics l_geographicMapInterface)
  (let (l_localVisitedList l_size l_geographicMapCellPosition l_isCellVisitedBoolean l_index l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_process_1 (JR.lexicalField this 'f_myFontProcessor) l_graphics)
            (jm_setColor_1 l_graphics (JR.lexicalField this 'f_RED))
            (setf l_localVisitedList (JR.lexicalField this 'f_visitedList))
            (setf l_size (jm_size_0 l_localVisitedList))
            (setf l_geographicMapCellPosition nil)
            (setf l_isCellVisitedBoolean nil)
            (progn
                (setf l_index l_size)
                (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                    (cl-block jcontinue
                (setf l_geographicMapCellPosition (jm_get_1 (JR.lexicalField this 'f_list) l_index))
                (setf l_isCellVisitedBoolean (jm_get_1 l_localVisitedList l_index))
                (if (not (jm_booleanValue_0 l_isCellVisitedBoolean))
                    (progn
                    (jm_paintNotVisitedRelativeToPoint_3 this l_graphics (jm_getAllBinaryTiledLayer_0 l_geographicMapInterface) (jm_getPoint_0 l_geographicMapCellPosition))))))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this "paintNotVisited" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this GeographicMapCellHistory))
  (let ()
    (cl-block jreturn
        (jm_clear_0 (JR.lexicalField this 'f_list))
        (jm_clear_0 (JR.lexicalField this 'f_visitedList))
        (setf (JR.lexicalField this 'f_totalVisited) 0))))
(JR.inheritStatics "GeographicMapCellHistory" "UpdateMyFontInterface")


(JR.classPackage "GeographicMapCellHistory" "org.allbinary.media.graphics.geography.map")

