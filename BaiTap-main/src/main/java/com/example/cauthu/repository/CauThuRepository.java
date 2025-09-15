package com.example.cauthu.repository;

import com.example.cauthu.entity.CauThu;
import org.springframework.stereotype.Repository;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

@Repository
public class CauThuRepository implements ICauThuRepository {

    private static List<CauThu> cauthuList = new ArrayList<>();

    static {
        cauthuList.add(new CauThu(
                1,
                "Kevin De Bruyne",
                LocalDate.parse("1991-06-28"),
                "33 năm",
                "Tiền vệ",
                "/images/kevin.jpg"));
        cauthuList.add(new CauThu(
                2,
                "Lionel Messi",
                LocalDate.parse("1987-06-24"),
                "37 năm",
                "Tiền đạo",
                "/images/ronaldo.jpg"));
    }

    @Override
    public List<CauThu> findAll() {
        return cauthuList;
    }
}
